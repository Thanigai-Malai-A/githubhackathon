# UnsaidTalks GitHub Portfolio Analyzer & Enhancer

const express = require('express');
const axios = require('axios');
const app = express();
const PORT = process.env.PORT || 3000;

app.use(express.json());

app.post('/analyze', async (req, res) => {
    const { githubUrl } = req.body;
    const username = githubUrl.split('/').pop();
    
    try {
        const userData = await axios.get(`https://api.github.com/users/${username}`);
        const reposData = await axios.get(`https://api.github.com/users/${username}/repos`);
        
        const score = calculatePortfolioScore(reposData.data);
        const feedback = generateFeedback(reposData.data);
        
        res.json({
            username: userData.data.login,
            score,
            feedback
        });
    } catch (error) {
        res.status(500).json({ error: 'Error fetching data from GitHub' });
    }
});

const calculatePortfolioScore = (repos) => {
    let score = 0;
    repos.forEach(repo => {
        score += repo.stargazers_count > 10 ? 1 : 0; // Example scoring logic
        score += repo.forks_count > 5 ? 1 : 0;
        score += repo.open_issues > 0 ? 0 : 1; // Penalize for open issues
    });
    return score;
};

const generateFeedback = (repos) => {
    const feedback = [];
    repos.forEach(repo => {
        if (!repo.description) {
            feedback.push(`Repository ${repo.name} lacks a description.`);
        }
        if (repo.language === null) {
            feedback.push(`Repository ${repo.name} has no specified programming language.`);
        }
    });
    return feedback;
};

app.listen(PORT, () => {
    console.log(`Server is running on port ${PORT}`);
});
