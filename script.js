document.addEventListener("DOMContentLoaded", function () {
    const ctx = document.getElementById('analyticsChart').getContext('2d');
    
    new Chart(ctx, {
        type: 'bar',
        data: {
            labels: ['Attendance %', 'Assignment 1', 'Mid-Term', 'Final Exam'],
            datasets: [{
                label: 'Student Performance Metric',
                data: [85, 78, 92, 88], // Replace with your data later
                backgroundColor: '#4361ee',
                borderWidth: 1
            }]
        },
        options: {
            responsive: true,
            scales: {
                y: { beginAtZero: true, max: 100 }
            }
        }
    });
});