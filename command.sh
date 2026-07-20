# REPO_URL https://github.com/Bound2Skool18/BlackbirdProj
npx create-react-app my-app
cd my-app
git init
git add .
git commit -m "Initial commit"
git branch -M master
git checkout -b update_logo
cat > src/App.js <<'APP'
import './App.css';

function App() {
  return (
    <div className="App">
      <header className="App-header">
        <a
          href="https://www.propelleraero.com/dirtmate/"
          target="_blank"
          rel="noopener noreferrer"
        >
          <img
            src="https://cdn-ikponof.nitrocdn.com/vGqfYAGlOLDkYkJqZhYIYKEsibdbZnkc/assets/images/optimized/rev-f684a87/www.propelleraero.com/wp-content/uploads/2023/05/footer-logo.svg"
            className="App-logo"
            alt="Propeller logo"
          />
        </a>
      </header>
    </div>
  );
}

export default App;
APP
git add src/App.js
git commit -m "Update logo and link"
git add src/App.css
git commit -m "Disable logo spin animation"
gh repo create BlackbirdProj --public --source=. --remote=origin --push
git push -u origin master
git push -u origin update_logo
gh pr create --base master --head update_logo --title "Update logo" --body "Replace the logo and update the link"
gh pr merge --merge --delete-branch
