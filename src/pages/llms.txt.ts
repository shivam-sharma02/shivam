/**
 * /llms.txt — a crawler-friendly summary of the site for LLM /
 * answer-engine indexers (ChatGPT, Perplexity, Claude, etc.).
 * Spec: https://llmstxt.org
 */
import { getCollection } from 'astro:content';
import { SITE } from '../consts';
import type { APIContext } from 'astro';

export async function GET(context: APIContext) {
  const posts = await getCollection('posts', ({ data }) => !data.draft);
  posts.sort((a, b) => b.data.date.getTime() - a.data.date.getTime());

  const site = context.site?.toString().replace(/\/$/, '') ?? SITE.url;

  const lines: string[] = [];
  lines.push(`# ${SITE.title}`);
  lines.push('');
  lines.push(`> ${SITE.description}`);
  lines.push('');
  lines.push(
    `${SITE.author} is an independent AI engineer focused on the production reliability of LLM applications. The site is the public surface for his work — focus areas, services, writing, and contact. He works with founders and engineering teams shipping LLM-powered products.`
  );
  lines.push('');
  lines.push('## About');
  lines.push('');
  lines.push(`- [About](${site}/about/) — services, principles, engagement model`);
  lines.push(`- [Now](${site}/now/) — current focus, writing pipeline, availability`);
  lines.push(`- [RSS feed](${site}/rss.xml)`);
  lines.push('');
  lines.push('## Focus areas');
  lines.push('');
  lines.push('- Evaluation systems for LLM applications (custom eval harnesses, error analysis, LLM-as-judge calibration)');
  lines.push('- Retrieval-augmented generation (hybrid search, rerankers, query routing, synthetic eval data)');
  lines.push('- Agent workflows (state machines, context engineering for long-running tasks)');
  lines.push('- Production engineering (prompt caching, model routing, structured outputs, observability)');
  lines.push('');
  lines.push('## Writing');
  lines.push('');
  if (posts.length === 0) {
    lines.push('_No posts published yet._');
  } else {
    for (const post of posts) {
      const date = post.data.date.toISOString().split('T')[0];
      lines.push(`- [${post.data.title}](${site}/posts/${post.id}/) — ${date}. ${post.data.description}`);
    }
  }
  lines.push('');
  lines.push('## Contact');
  lines.push('');
  lines.push(`- Email: ${SITE.email}`);
  lines.push('');

  return new Response(lines.join('\n'), {
    headers: {
      'Content-Type': 'text/plain; charset=utf-8',
      'Cache-Control': 'public, max-age=3600',
    },
  });
}
