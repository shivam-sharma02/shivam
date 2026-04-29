/**
 * Tiny scroll-reveal: any element with [data-reveal] fades + lifts
 * into view once. Uses IntersectionObserver. Honours
 * prefers-reduced-motion automatically (no observer if reduced).
 */
const prefersReduced = window.matchMedia('(prefers-reduced-motion: reduce)').matches;

if (!prefersReduced && 'IntersectionObserver' in window) {
  const els = document.querySelectorAll<HTMLElement>('[data-reveal]');

  els.forEach((el) => el.classList.add('reveal'));

  const io = new IntersectionObserver(
    (entries) => {
      entries.forEach((entry) => {
        if (entry.isIntersecting) {
          entry.target.classList.add('in');
          io.unobserve(entry.target);
        }
      });
    },
    { threshold: 0.08, rootMargin: '0px 0px -40px 0px' }
  );

  els.forEach((el) => io.observe(el));
}
