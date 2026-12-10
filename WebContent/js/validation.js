function setError(id, message) {
    const el = document.getElementById(id);
    if (el) el.innerText = message;
}

function validateRegister() {
    let valid = true;
    const username = document.getElementById("username").value.trim();
    const email = document.getElementById("email").value.trim();
    const password = document.getElementById("password").value.trim();

    setError("unameErr", "");
    setError("emailErr", "");
    setError("passErr", "");

    if (username === "") {
        setError("unameErr", "Username is required");
        valid = false;
    } else if (username.length < 3) {
        setError("unameErr", "Use at least 3 characters");
        valid = false;
    }

    if (!/^[^\s@]+@[^\s@]+\.[^\s@]+$/.test(email)) {
        setError("emailErr", "Enter a valid email address");
        valid = false;
    }

    if (password.length < 6) {
        setError("passErr", "Password must be at least 6 characters");
        valid = false;
    }

    if (valid) {
        // Represent user data using JSON (simple structure)
        const userData = { username: username, email: email };
        console.log("Submitting:", JSON.stringify(userData));
    }
    return valid;
}

function validateLogin() {
    let valid = true;
    const username = document.getElementById("lusername").value.trim();
    const password = document.getElementById("lpassword").value.trim();

    setError("lunameErr", "");
    setError("lpassErr", "");

    if (username === "") {
        setError("lunameErr", "Username is required");
        valid = false;
    }
    if (password === "") {
        setError("lpassErr", "Password is required");
        valid = false;
    }
    return valid;
}

function togglePassword(id, button) {
    const input = document.getElementById(id);
    if (input.type === "password") {
        input.type = "text";
        button.innerText = "Hide";
    } else {
        input.type = "password";
        button.innerText = "Show";
    }
}

(function showUrlMessage() {
    const params = new URLSearchParams(window.location.search);
    const box = document.getElementById("loginMessage");
    if (!box) return;
    if (params.get("registered") === "true") {
        box.innerHTML = '<div class="success-message">✓ Account created successfully. You can sign in now.</div>';
    }
    if (params.get("logout") === "true") {
        box.innerHTML = '<div class="success-message">✓ You have been logged out successfully.</div>';
    }
})();
