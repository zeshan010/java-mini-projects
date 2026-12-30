<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%
    String mode = (String) request.getAttribute("mode");
    if (!"register".equals(mode)) {
        mode = "login";
    }
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Login & Register</title>
    <script src="https://cdn.tailwindcss.com"></script>
    <style>
        html, body { min-height: 100%; }
        body { overflow-y: auto; }
        .form-panel { animation: slideIn .3s ease; }
        @keyframes slideIn {
            from { opacity: 0; transform: translateY(8px); }
            to { opacity: 1; transform: translateY(0); }
        }
    </style>
</head>
<body class="min-h-screen flex items-center justify-center bg-gradient-to-br from-indigo-600 via-purple-600 to-pink-500 px-3 py-2">
    <div class="w-full max-w-md bg-white rounded-2xl shadow-2xl p-4 sm:p-5 my-auto">

        <div class="text-center mb-3">
            <div class="w-9 h-9 mx-auto mb-1 rounded-xl bg-gradient-to-br from-indigo-500 to-purple-600 flex items-center justify-center text-white text-2xl">✦</div>
            <h1 id="heading" class="text-xl font-bold text-gray-800"><%= "register".equals(mode) ? "Create Account" : "Welcome Back!" %></h1>
            <p id="subheading" class="text-gray-500 mt-1 text-xs"><%= "register".equals(mode) ? "Join us and get started today" : "Login to access your account" %></p>
        </div>

        <%-- Display simple feedback after redirect. Do not display exception details to users. --%>
        <% if ("true".equals(request.getParameter("success"))) { %>
            <p class="mb-3 rounded-lg bg-green-50 p-3 text-sm text-green-700">Registration successful. Please log in.</p>
        <% } %>
        <% if ("true".equals(request.getParameter("error"))) { %>
            <p class="mb-3 rounded-lg bg-red-50 p-3 text-sm text-red-700">Something went wrong. Please try again.</p>
        <% } %>

        <div class="flex bg-gray-100 p-1 rounded-xl mb-3">
            <button type="button" id="loginTab" onclick="switchTab('login')"
                class="w-1/2 py-2 rounded-lg font-semibold text-sm transition">Login</button>
            <button type="button" id="registerTab" onclick="switchTab('register')"
                class="w-1/2 py-2 rounded-lg font-semibold text-sm transition">Register</button>
        </div>

        <!-- Login form -->
        <form id="loginForm"
              action="${pageContext.request.contextPath}/login"
              method="post"
              class="form-panel space-y-3 <%= "login".equals(mode) ? "" : "hidden" %>">
            <div>
                <label for="loginEmail" class="block text-xs font-semibold text-gray-700 mb-0.5">Email</label>
                <input id="loginEmail" name="email" type="email" required
                    placeholder="name@example.com" autocomplete="email"
                    class="w-full px-3 py-2 rounded-lg border border-gray-200 bg-gray-50 outline-none focus:ring-2 focus:ring-indigo-500 text-sm">
            </div>

            <div>
                <label for="loginPassword" class="block text-xs font-semibold text-gray-700 mb-0.5">Password</label>
                <div class="relative">
                    <input id="loginPassword" name="password" type="password" required
                        placeholder="Enter your password" autocomplete="current-password"
                        class="w-full px-3 py-2 pr-14 rounded-lg border border-gray-200 bg-gray-50 outline-none focus:ring-2 focus:ring-indigo-500 text-sm">
                    <button type="button" onclick="togglePassword('loginPassword', this)"
                        class="absolute right-3 top-2.5 text-indigo-600 text-xs font-semibold">SHOW</button>
                </div>
            </div>

            <div class="flex justify-between items-center text-xs">
                <label class="flex items-center gap-2 text-gray-500">
                    <input type="checkbox" name="remember" class="accent-indigo-600 w-4 h-4">Remember me
                </label>
                <a href="#" class="text-indigo-600 font-semibold hover:underline">Forgot Password?</a>
            </div>

            <button type="submit"
                class="w-full py-2 rounded-lg text-white font-bold text-sm bg-gradient-to-r from-indigo-600 to-purple-600 hover:from-indigo-700 hover:to-purple-700 shadow-md transition">Login Now →</button>

            <p class="text-center text-xs text-gray-500 pt-1">
                Don't have an account?
                <button type="button" onclick="switchTab('register')" class="text-indigo-600 font-bold hover:underline">Sign Up</button>
            </p>
        </form>

        <!-- Registration form -->
        <form id="registerForm"
              action="<%= request.getContextPath() %>/register"
              method="post"
              class="form-panel space-y-2 <%= "register".equals(mode) ? "" : "hidden" %>">
            <div>
                <label for="username" class="block text-xs font-semibold text-gray-700 mb-0.5">Username</label>
                <input id="username" name="username" type="text" required
                    placeholder="Enter your username" autocomplete="username"
                    class="w-full px-3 py-2 rounded-lg border border-gray-200 bg-gray-50 outline-none focus:ring-2 focus:ring-indigo-500 text-sm">
            </div>

            <div>
                <label for="registerEmail" class="block text-xs font-semibold text-gray-700 mb-0.5">Email</label>
                <input id="registerEmail" name="email" type="email" required
                    placeholder="name@example.com" autocomplete="email"
                    class="w-full px-3 py-2 rounded-lg border border-gray-200 bg-gray-50 outline-none focus:ring-2 focus:ring-indigo-500 text-sm">
            </div>

            <div>
                <label for="registerPassword" class="block text-xs font-semibold text-gray-700 mb-0.5">Password</label>
                <div class="relative">
                    <input id="registerPassword" name="password" type="password" minlength="8" required
                        placeholder="Create a password" autocomplete="new-password"
                        class="w-full px-3 py-2 pr-14 rounded-lg border border-gray-200 bg-gray-50 outline-none focus:ring-2 focus:ring-indigo-500 text-sm">
                    <button type="button" onclick="togglePassword('registerPassword', this)"
                        class="absolute right-3 top-2.5 text-indigo-600 text-xs font-semibold">SHOW</button>
                </div>
            </div>

            <div>
                <label for="location" class="block text-xs font-semibold text-gray-700 mb-0.5">Location</label>
                <input id="location" name="location" type="text" required
                    placeholder="Enter your city or location"
                    class="w-full px-3 py-2 rounded-lg border border-gray-200 bg-gray-50 outline-none focus:ring-2 focus:ring-indigo-500 text-sm">
            </div>

            <div>
                <label for="contact" class="block text-xs font-semibold text-gray-700 mb-0.5">Contact</label>
                <input id="contact" name="contact" type="tel" required
                    placeholder="Enter your contact number" autocomplete="tel"
                    pattern="[0-9+\-\s()]{7,20}" title="Enter a valid contact number"
                    class="w-full px-3 py-2 rounded-lg border border-gray-200 bg-gray-50 outline-none focus:ring-2 focus:ring-indigo-500 text-sm">
            </div>

            <button type="submit"
                class="w-full py-2 rounded-lg text-white font-bold text-sm bg-gradient-to-r from-indigo-600 to-purple-600 hover:from-indigo-700 hover:to-purple-700 shadow-md transition">Create Account →</button>

            <p class="text-center text-xs text-gray-500 pt-1">
                Already have an account?
                <button type="button" onclick="switchTab('login')" class="text-indigo-600 font-bold hover:underline">Login</button>
            </p>
        </form>

        <div class="border-t border-gray-100 mt-3 pt-2 text-center">
            <p class="text-xs text-gray-400">© 2026 Your Company. All rights reserved.</p>
        </div>
    </div>

    <script>
        function switchTab(type) {
            const loginForm = document.getElementById('loginForm');
            const registerForm = document.getElementById('registerForm');
            const loginTab = document.getElementById('loginTab');
            const registerTab = document.getElementById('registerTab');
            const heading = document.getElementById('heading');
            const subheading = document.getElementById('subheading');

            const activeClass = 'w-1/2 py-2 rounded-lg font-semibold text-sm bg-white text-indigo-600 shadow transition';
            const inactiveClass = 'w-1/2 py-2 rounded-lg font-semibold text-sm text-gray-500 transition';

            if (type === 'login') {
                loginForm.classList.remove('hidden');
                registerForm.classList.add('hidden');
                loginTab.className = activeClass;
                registerTab.className = inactiveClass;
                heading.textContent = 'Welcome Back!';
                subheading.textContent = 'Login to access your account';
            } else {
                registerForm.classList.remove('hidden');
                loginForm.classList.add('hidden');
                registerTab.className = activeClass;
                loginTab.className = inactiveClass;
                heading.textContent = 'Create Account';
                subheading.textContent = 'Join us and get started today';
            }
        }

        function togglePassword(id, button) {
            const input = document.getElementById(id);
            if (input.type === 'password') {
                input.type = 'text';
                button.textContent = 'HIDE';
            } else {
                input.type = 'password';
                button.textContent = 'SHOW';
            }
        }

        // Select the initial tab based on the mode supplied by the JSP/servlet.
        switchTab('<%= mode %>');
    </script>
</body>
</html>
