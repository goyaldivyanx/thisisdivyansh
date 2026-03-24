/**
 * script.js
 * Handles scroll animations and magnetic interactive elements.
 */

document.addEventListener('DOMContentLoaded', () => {

    // 1. Scroll Reveal Animation via Intersection Observer
    const observerOptions = {
        root: null,
        rootMargin: '0px',
        threshold: 0.15
    };

    const observer = new IntersectionObserver((entries, observer) => {
        entries.forEach(entry => {
            if (entry.isIntersecting) {
                entry.target.classList.add('is-visible');
                // Optional: Stop observing once revealed to keep it visible
                // observer.unobserve(entry.target); 
            }
        });
    }, observerOptions);

    const sections = document.querySelectorAll('.fade-in-section');
    sections.forEach(section => {
        observer.observe(section);
    });

    // 2. Magnetic Button Effect
    // Applies a subtle "pull" effect towards the mouse on hover
    const magneticElements = document.querySelectorAll('.magnetic');

    magneticElements.forEach(elem => {
        elem.addEventListener('mousemove', (e) => {
            const rect = elem.getBoundingClientRect();
            // Calculate center of element
            const h = rect.width / 2;
            const v = rect.height / 2;
            
            // Calculate mouse position relative to center
            const x = e.clientX - rect.left - h;
            const y = e.clientY - rect.top - v;

            // Soften movement impact
            const pullX = x * 0.2;
            const pullY = y * 0.2;

            elem.style.transform = `translate(${pullX}px, ${pullY}px)`;
        });

        // Reset on mouse out
        elem.addEventListener('mouseleave', () => {
            elem.style.transform = `translate(0px, 0px)`;
        });
    });
});
