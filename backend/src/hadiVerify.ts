import type { HadiModel } from './hadi.js';

/**
 * A second, separate look at a live answer before it leaves the service.
 *
 * The first model writes the answer. A second call, with its own strict
 * instructions and none of the first one's persona, is shown the EVIDENCE the
 * answer was meant to rest on and the ANSWER, and names the sentences that
 * say something the evidence does not support. Those sentences are removed.
 *
 * What this is and is not. It is a check that catches many unsupported
 * claims. It cannot prove an interpretation correct, and a model checking a
 * model can miss things. So it never produces a "verified" word: the app says
 * only what was removed, and a reply the check could not run on is passed on
 * marked as not checked.
 */

export const VERIFIER_MARK = 'You are a strict fact-checker.';

const SYSTEM_ISLAM =
  `${VERIFIER_MARK} You are shown EVIDENCE (passages from a checked Islamic library and the ` +
  'user’s question) and an ANSWER written for a Muslim app. List every sentence of the ANSWER ' +
  'that states a fact, a teaching, a ruling, a number, a name or a quotation that the EVIDENCE ' +
  'does not support. Greetings, kind words, and plain statements that the answer does not know ' +
  'or that a scholar should be asked are not claims. Copy each sentence EXACTLY as written. ' +
  'Reply with JSON only, in this form: {"unsupported":["sentence", "sentence"]}. If every ' +
  'claim is supported, reply {"unsupported":[]}. Do not explain.';

const SYSTEM_COMPARATIVE =
  `${VERIFIER_MARK} You are shown EVIDENCE (passages from a checked Islamic library and the ` +
  'user’s question) and an ANSWER about another religion written for a Muslim app. List every ' +
  'sentence of the ANSWER that (a) says what Islam teaches without the EVIDENCE supporting it, ' +
  'or (b) gives a specific name, date, number, manuscript, quotation or attribution about ' +
  'another religion that you are not confident is correct, or (c) states a disputed claim as ' +
  'plain fact without saying whose view it is, or (d) mocks or insults a faith. Copy each ' +
  'sentence EXACTLY as written. Reply with JSON only, in this form: ' +
  '{"unsupported":["sentence"]}. If there is none, reply {"unsupported":[]}. Do not explain.';

const SYSTEM_STUDENT =
  `${VERIFIER_MARK} You are shown EVIDENCE (the text of one lesson for a child) and an ANSWER ` +
  'written for that child. List every sentence of the ANSWER that states a fact, a ruling, a ' +
  'name, a number or a quotation that the EVIDENCE does not contain, and any sentence that is ' +
  'not suitable for a child. Copy each sentence EXACTLY as written. Reply with JSON only, in ' +
  'this form: {"unsupported":["sentence"]}. If there is none, reply {"unsupported":[]}. Do not explain.';

const SYSTEM_GENERAL =
  `${VERIFIER_MARK} You are shown EVIDENCE (passages from a checked Islamic library, possibly ` +
  'none) and the user’s question and an ANSWER to an everyday question written for a Muslim ' +
  'app. List every sentence of the ANSWER that (a) says what Islam teaches, rules, or quotes the ' +
  'Qur’an or a hadith, without the EVIDENCE supporting it, or (b) gives a specific name, date, ' +
  'number, price, dose, law or statistic that you are not confident is correct, or (c) is ' +
  'medical, legal or financial advice for the person’s own case rather than general ' +
  'information, or (d) encourages anything forbidden in Islam or anything unsafe. Copy each ' +
  'sentence EXACTLY as written. Reply with JSON only, in this form: ' +
  '{"unsupported":["sentence"]}. If there is none, reply {"unsupported":[]}. Do not explain.';

export type VerifyMode = 'islam' | 'comparative' | 'student' | 'general';

export function verifierSystem(mode: VerifyMode): string {
  return mode === 'comparative' ? SYSTEM_COMPARATIVE : mode === 'student' ? SYSTEM_STUDENT : mode === 'general' ? SYSTEM_GENERAL : SYSTEM_ISLAM;
}

/** The sentences the checker named, or null when its reply was not usable. */
export function parseUnsupported(raw: string): string[] | null {
  const m = /\{[\s\S]*\}/.exec(raw);
  if (!m) return null;
  let j: unknown;
  try {
    j = JSON.parse(m[0]);
  } catch {
    return null;
  }
  if (typeof j !== 'object' || j === null) return null;
  const u = (j as { unsupported?: unknown }).unsupported;
  if (!Array.isArray(u)) return null;
  return u.filter((x): x is string => typeof x === 'string' && x.trim() !== '').slice(0, 20);
}

export interface Verified {
  text: string;
  /** Sentences taken out because the check named them. */
  removed: number;
  /** False when the check could not run; the text is then unchanged. */
  checked: boolean;
}

/** The text without the sentences named, matching only sentences really in it. */
export function removeSentences(text: string, unsupported: string[]): { text: string; removed: number } {
  const bad = new Set(unsupported.map((s) => s.trim()));
  let removed = 0;
  const lines = text.split('\n').map((line) => {
    const parts = line.split(/(?<=[.!?])\s+/);
    const kept = parts.filter((p) => {
      if (bad.has(p.trim())) {
        removed++;
        return false;
      }
      return true;
    });
    return kept.join(' ');
  });
  return { text: lines.join('\n').replace(/\n{3,}/g, '\n\n').trim(), removed };
}

/** Shown when the check removed so much that little of the answer is left. */
export const NOTHING_LEFT =
  'I could not confirm enough of what I was going to say to stand behind it. Please ask in other ' +
  'words, or ask a qualified scholar.';

export async function verifyAnswer(
  model: HadiModel,
  mode: VerifyMode,
  evidence: string,
  answer: string,
): Promise<Verified> {
  let raw: string;
  try {
    raw = await model.complete({
      system: verifierSystem(mode),
      messages: [{ role: 'user', content: `EVIDENCE:\n${evidence}\n\nANSWER:\n${answer}` }],
      maxTokens: 400,
      preferSmall: true,
    });
  } catch {
    return { text: answer, removed: 0, checked: false };
  }
  const unsupported = parseUnsupported(raw);
  if (unsupported === null) return { text: answer, removed: 0, checked: false };
  const r = removeSentences(answer, unsupported);
  // Keep a minimum: if little survives, say so honestly instead of a stub.
  const sentences = answer.split(/(?<=[.!?])\s+|\n+/).filter((s) => s.trim() !== '').length;
  if (r.removed > 0 && (r.text.trim() === '' || r.removed >= Math.max(2, sentences * 0.6))) {
    return { text: NOTHING_LEFT, removed: r.removed, checked: true };
  }
  return { text: r.text, removed: r.removed, checked: true };
}
