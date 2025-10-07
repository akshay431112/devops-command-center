// Simple client-side search: indexes commands JSON bundled below as 'commandsIndex' (generated)
const resultsEl = document.getElementById('results');
document.getElementById('search').addEventListener('input', (e) => {
  const q = e.target.value.trim().toLowerCase();
  if (!q) { resultsEl.innerHTML = ''; return; }
  const out = commandsIndex.filter(item => (item.tool + ' ' + item.command + ' ' + (item.description||'')).toLowerCase().includes(q))
    .slice(0, 20)
    .map(i => `<div class="card mb-2"><div class="card-body"><b>${i.tool}</b><pre>${i.command}</pre><div>${i.description||''}</div></div></div>`)
    .join('');
  resultsEl.innerHTML = out || '<div class="text-muted">No results</div>';
});

// Example index -- keep in sync with commands/*.md for convenience
const commandsIndex = [
  {"tool":"Git", "command":"git clone <repo-url>", "description":"Clone a repository"},
  {"tool":"Docker", "command":"docker build -t app .", "description":"Build Docker image"},
  {"tool":"Kubernetes", "command":"kubectl apply -f deployment.yaml", "description":"Apply k8s manifest"},
  {"tool":"Terraform", "command":"terraform init", "description":"Initialize Terraform working directory"},
  {"tool":"AWS", "command":"aws s3 ls", "description":"List S3 buckets (requires aws-cli configured)"},
  {"tool":"Jenkins", "command":"pipeline { ... }", "description":"Declarative Jenkinsfile example"}
];
