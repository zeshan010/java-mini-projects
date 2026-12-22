<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>


<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Login & Register</title>
    <script src="https://cdn.tailwindcss.com"></script>

    <style>
        .form-panel {
            animation: slideIn .3s ease;
        }

        @keyframes slideIn {
            from { opacity: 0; transform: translateY(8px); }
            to { opacity: 1; transform: translateY(0); }
        }
    </style>
</head>

<body class="min-h-screen flex items-center justify-center
    bg-gradient-to-br from-indigo-600 via-purple-600 to-pink-500 p-3">

    <div class="w-full max-w-md bg-white rounded-2xl shadow-2xl p-5 sm:p-6 my-auto">

        <!-- Header -->
        <div class="text-center mb-5">
            <div class="w-11 h-11 mx-auto mb-2 rounded-xl
                bg-gradient-to-br from-indigo-500 to-purple-600
                flex items-center justify-center text-white text-2xl">
                ✦
            </div>

            <h1 id="heading" class="text-2xl font-bold text-gray-800">
                Welcome Back!
            </h1>

            <p id="subheading" class="text-gray-500 mt-1 text-xs">
                Login to access your account
            </p>
        </div>

        <!-- Tabs -->
        <div class="flex bg-gray-100 p-1 rounded-xl mb-5">

            <button type="button" id="loginTab"
                onclick="switchTab('login')"
                class="w-1/2 py-2 rounded-lg font-semibold text-sm
                bg-white text-indigo-600 shadow transition">
                Login
            </button>

            <button type="button" id="registerTab"
                onclick="switchTab('register')"
                class="w-1/2 py-2 rounded-lg font-semibold text-sm
                text-gray-500 transition">
                Register
            </button>
        </div>

        <!-- Login Form -->
        <form id="loginForm" class="form-panel space-y-3">

            <div>
                <label class="block text-sm font-semibold text-gray-700 mb-1">
                    Email 
                </label>
                <input type="email" required
                    placeholder="name@example.com"
                    class="w-full px-4 py-2.5 rounded-lg border border-gray-200
                    bg-gray-50 outline-none focus:ring-2 focus:ring-indigo-500 text-sm">
            </div>

            <div>
                <label class="block text-sm font-semibold text-gray-700 mb-1">
                    Password
                </label>

                <div class="relative">
                    <input type="password" id="loginPassword" required
                        placeholder="Enter your password"
                        class="w-full px-4 py-2.5 pr-16 rounded-lg border border-gray-200
                        bg-gray-50 outline-none focus:ring-2 focus:ring-indigo-500 text-sm">

                    <button type="button"
                        onclick="togglePassword('loginPassword', this)"
                        class="absolute right-4 top-3 text-indigo-600 text-xs font-semibold">
                        SHOW
                    </button>
                </div>
            </div>

            <div class="flex justify-between items-center text-xs">
                <label class="flex items-center gap-2 text-gray-500">
                    <input type="checkbox" class="accent-indigo-600 w-4 h-4">
                    Remember me
                </label>

                <a href="#" class="text-indigo-600 font-semibold hover:underline">
                    Forgot Password?
                </a>
            </div>

            <button type="submit"
                class="w-full py-2.5 rounded-lg text-white font-bold text-sm
                bg-gradient-to-r from-indigo-600 to-purple-600
                hover:from-indigo-700 hover:to-purple-700 shadow-md transition">
                Login Now →
            </button>

            <p class="text-center text-xs text-gray-500 pt-1">
                Don't have an account?
                <button type="button" onclick="switchTab('register')"
                    class="text-indigo-600 font-bold hover:underline">
                    Sign Up
                </button>
            </p>
        </form>

        <!-- Register Form -->
        <form id="registerForm" class="form-panel space-y-3 hidden">

            <!-- Username -->
            <div>
                <label class="block text-sm font-semibold text-gray-700 mb-1">
                    Username
                </label>

                <input type="text" name="username" required
                    placeholder="Enter your username"
                    autocomplete="username"
                    class="w-full px-4 py-2.5 rounded-lg border border-gray-200
                    bg-gray-50 outline-none focus:ring-2 focus:ring-indigo-500 text-sm">
            </div>

            <!-- Email -->
            <div>
                <label class="block text-sm font-semibold text-gray-700 mb-1">
                    Email 
                </label>

                <input type="email" name="email" required
                    placeholder="name@example.com"
                    autocomplete="email"
                    class="w-full px-4 py-2.5 rounded-lg border border-gray-200
                    bg-gray-50 outline-none focus:ring-2 focus:ring-indigo-500 text-sm">
            </div>

            <!-- Password -->
            <div>
                <label class="block text-sm font-semibold text-gray-700 mb-1">
                    Password
                </label>

                <div class="relative">
                    <input type="password" name="password"
                        id="registerPassword" minlength="8" required
                        placeholder="Create a password"
                        autocomplete="new-password"
                        class="w-full px-4 py-2.5 pr-16 rounded-lg border border-gray-200
                        bg-gray-50 outline-none focus:ring-2 focus:ring-indigo-500 text-sm">

                    <button type="button"
                        onclick="togglePassword('registerPassword', this)"
                        class="absolute right-4 top-3 text-indigo-600 text-xs font-semibold">
                        SHOW
                    </button>
                </div>
            </div>

            <!-- Contact -->
            <div>
                <label class="block text-sm font-semibold text-gray-700 mb-1">
                    Contact 
                </label>

                <input type="tel" name="contact" required
                    placeholder="Enter your contact number"
                    autocomplete="tel"
                    pattern="[0-9+\-\s()]{7,20}"
                    title="Enter a valid contact number"
                    class="w-full px-4 py-2.5 rounded-lg border border-gray-200
                    bg-gray-50 outline-none focus:ring-2 focus:ring-indigo-500 text-sm">
            </div>

            <!-- Submit -->
            <button type="submit"
                class="w-full py-2.5 rounded-lg text-white font-bold text-sm
                bg-gradient-to-r from-indigo-600 to-purple-600
                hover:from-indigo-700 hover:to-purple-700 shadow-md transition">
                Create Account →
            </button>

            <p class="text-center text-xs text-gray-500 pt-1">
                Already have an account?
                <button type="button" onclick="switchTab('login')"
                    class="text-indigo-600 font-bold hover:underline">
                    Login
                </button>
            </p>
        </form>

        <!-- Footer -->
        <div class="border-t border-gray-100 mt-4 pt-3 text-center">
            <p class="text-xs text-gray-400">
                © 2026 Your Company. All rights reserved.
            </p>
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

            const activeClass =
                'w-1/2 py-2 rounded-lg font-semibold text-sm bg-white text-indigo-600 shadow transition';

            const inactiveClass =
                'w-1/2 py-2 rounded-lg font-semibold text-sm text-gray-500 transition';

            if (type === 'login') {
                loginForm.classList.remove('hidden');
                registerForm.classList.add('hidden');

                loginForm.classList.remove('form-panel');
                void loginForm.offsetWidth;
                loginForm.classList.add('form-panel');

                loginTab.className = activeClass;
                registerTab.className = inactiveClass;

                heading.textContent = 'Welcome Back!';
                subheading.textContent = 'Login to access your account';

            } else {
                registerForm.classList.remove('hidden');
                loginForm.classList.add('hidden');

                registerForm.classList.remove('form-panel');
                void registerForm.offsetWidth;
                registerForm.classList.add('form-panel');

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

        document.getElementById('loginForm').addEventListener('submit', function(e) {
            e.preventDefault();
            alert('Login form submitted!');
        });

        document.getElementById('registerForm').addEventListener('submit', function(e) {
            e.preventDefault();
            alert('Registration successful!');
        });
    </script>

</body>
</html>
