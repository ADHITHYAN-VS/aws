document.addEventListener('DOMContentLoaded', () => {
    const input = document.getElementById('userInput');
    const submitBtn = document.getElementById('submitBtn');
    const dataList = document.getElementById('dataList');

    // Fetch initial data
    fetchData();

    submitBtn.addEventListener('click', async () => {
        const content = input.value.trim();
        if (!content) return;

        submitBtn.disabled = true;
        submitBtn.textContent = 'Saving...';

        try {
            const response = await fetch('/api/store', {
                method: 'POST',
                headers: { 'Content-Type': 'application/json' },
                body: JSON.stringify({ content })
            });

            if (response.ok) {
                input.value = '';
                fetchData();
            }
        } catch (error) {
            console.error('Error saving data:', error);
        } finally {
            submitBtn.disabled = false;
            submitBtn.textContent = 'Save to DB';
        }
    });

    async function fetchData() {
        try {
            const response = await fetch('/api/data');
            const data = await response.json();
            
            dataList.innerHTML = '';
            
            if (data.length === 0) {
                dataList.innerHTML = '<p class="loading">No records found yet.</p>';
                return;
            }

            data.forEach(item => {
                const div = document.createElement('div');
                div.className = 'item';
                div.textContent = item.content;
                dataList.appendChild(div);
            });
        } catch (error) {
            dataList.innerHTML = '<p class="loading">Error loading data.</p>';
            console.error('Error fetching data:', error);
        }
    }
});
