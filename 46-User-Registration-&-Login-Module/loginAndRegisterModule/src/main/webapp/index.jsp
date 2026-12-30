<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Welcome | MyWebsite</title>

    <script src="https://cdn.tailwindcss.com"></script>

    <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;500;600;700;800&display=swap"
          rel="stylesheet">

    <style>
        body {
            font-family: 'Poppins', sans-serif;
        }

        .hero-gradient {
            background: linear-gradient(135deg, #312e81, #4f46e5, #7c3aed);
        }
    </style>
</head>

<body class="bg-gray-50 text-gray-800 min-h-screen flex flex-col">

    <%
        String contextPath = request.getContextPath();
    %>

    <!-- Navbar -->
    <nav class="bg-white shadow-md shrink-0">
        <div class="max-w-7xl mx-auto px-6 py-3 flex justify-between items-center">

            <a href="<%= contextPath %>/index.jsp"
               class="text-2xl font-bold text-indigo-600">
                MyWebsite<span class="text-purple-500">.</span>
            </a>

            <div class="flex items-center gap-3">

                <a href="<%= contextPath %>/loginReg?mode=login"
                   class="px-5 py-2 text-indigo-600 font-semibold hover:text-indigo-800 transition">
                    Login
                </a>

                <a href="<%= contextPath %>/loginReg?mode=register"
                   class="bg-indigo-600 text-white px-5 py-2 rounded-lg font-semibold
                          hover:bg-indigo-700 transition shadow-md">
                    Register
                </a>

            </div>
        </div>
    </nav>


    <!-- Hero Section -->
    <main class="hero-gradient flex-1 flex items-center">

        <div class="max-w-7xl mx-auto px-6 py-8 w-full grid md:grid-cols-2 gap-10 items-center">

            <!-- Hero Content -->
            <div class="text-white">

                <span class="bg-white/20 px-4 py-2 rounded-full text-sm font-medium">
                    ✨ Welcome to Our Platform
                </span>

                <h1 class="text-4xl lg:text-6xl font-bold leading-tight mt-7">
                    Your Journey
                    <span class="text-yellow-300">Starts Here.</span>
                </h1>

                <p class="mt-5 text-lg text-indigo-100 leading-relaxed">
                    Discover a smarter and simpler way to manage everything
                    in one place. Join our community and experience something
                    amazing.
                </p>

                <div class="mt-8 flex flex-wrap gap-4">

                    <a href="<%= contextPath %>/loginReg?mode=register"
                       class="bg-white text-indigo-700 px-8 py-3 rounded-lg
                              font-semibold shadow-lg hover:bg-gray-100 transition">
                        Get Started →
                    </a>

                    <a href="<%= contextPath %>/loginReg?mode=login"
                       class="border border-white text-white px-8 py-3 rounded-lg
                              font-semibold hover:bg-white hover:text-indigo-700 transition">
                        Login
                    </a>

                </div>

                <p class="mt-5 text-sm text-indigo-200">
                    Already have an account? Welcome back!
                </p>

            </div>


            <!-- Illustration Card -->
            <div class="flex justify-center">

                <div class="bg-white/10 backdrop-blur-lg border border-white/20
                            rounded-3xl p-6 md:p-8 shadow-2xl w-full max-w-md">

                    <div class="bg-white rounded-2xl p-6 shadow-lg">

                        <div class="flex justify-between items-center mb-6">

                            <div>
                                <p class="text-gray-400 text-sm">Welcome aboard</p>

                                <h2 class="text-2xl font-bold text-gray-800">
                                    Hello, Friend! 👋
                                </h2>
                            </div>

                            <div class="text-4xl">🚀</div>

                        </div>


                        <div class="space-y-4">

                            <div class="bg-indigo-50 p-4 rounded-xl flex items-center gap-4">

                                <div class="bg-indigo-600 text-white p-3 rounded-lg">
                                    🌟
                                </div>

                                <div>
                                    <h3 class="font-semibold text-gray-800">
                                        Easy to Use
                                    </h3>

                                    <p class="text-gray-500 text-sm">
                                        Simple and intuitive experience
                                    </p>
                                </div>

                            </div>


                            <div class="bg-purple-50 p-4 rounded-xl flex items-center gap-4">

                                <div class="bg-purple-600 text-white p-3 rounded-lg">
                                    🔒
                                </div>

                                <div>
                                    <h3 class="font-semibold text-gray-800">
                                        Secure Access
                                    </h3>

                                    <p class="text-gray-500 text-sm">
                                        Your account matters to us
                                    </p>
                                </div>

                            </div>


                            <div class="bg-blue-50 p-4 rounded-xl flex items-center gap-4">

                                <div class="bg-blue-600 text-white p-3 rounded-lg">
                                    ⚡
                                </div>

                                <div>
                                    <h3 class="font-semibold text-gray-800">
                                        Fast & Reliable
                                    </h3>

                                    <p class="text-gray-500 text-sm">
                                        Everything in one place
                                    </p>
                                </div>

                            </div>

                        </div>


                        <a href="<%= contextPath %>/loginReg?mode=register"
                           class="block text-center mt-6 bg-indigo-600 text-white
                                  py-3 rounded-xl font-semibold hover:bg-indigo-700 transition">
                            Create Your Account
                        </a>

                    </div>
                </div>
            </div>

        </div>
    </main>


    <!-- Footer -->
    <footer class="bg-gray-900 text-gray-400 py-4 px-6 shrink-0">

        <div class="max-w-7xl mx-auto flex flex-col md:flex-row
                    justify-between items-center gap-2">

            <h2 class="text-lg font-bold text-white">
                MyWebsite<span class="text-indigo-400">.</span>
            </h2>

            <p class="text-xs">
                © 2026 MyWebsite. All rights reserved.
            </p>

            <div class="flex gap-5 text-sm">

                <a href="<%= contextPath %>/loginReg?mode=login"
                   class="hover:text-white transition">
                    Login
                </a>

                <a href="<%= contextPath %>/loginReg?mode=register"
                   class="hover:text-white transition">
                    Register
                </a>

            </div>

        </div>

    </footer>

</body>
</html>
```