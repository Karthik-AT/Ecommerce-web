<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<% response.setHeader("Cache-Control", "no-cache, no-store, must-revalidate"); %>

<!DOCTYPE html>
<html lang="en">
<head>
    <title>Admin Dashboard — JSP Ecom</title>
    <meta charset="utf-8">
    <meta name="viewport" content="width=device-width, initial-scale=1, shrink-to-fit=no">
    <link rel="icon" type="image/png" href="${pageContext.request.contextPath}/static/images/logo.png?v=20260506"/>
    <link rel="stylesheet" href="https://fonts.googleapis.com/css2?family=Inter:wght@300;400;500;600;700&family=Space+Grotesk:wght@400;500;700&display=swap">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/static/css/bootstrap.min.css?v=20260506">
    <style>
        *, *::before, *::after { box-sizing: border-box; margin: 0; padding: 0; }

        body {
            font-family: 'Inter', 'Space Grotesk', sans-serif;
            background: #0f1117;
            color: #e2e8f0;
            min-height: 100vh;
        }

        /* ── TOP NAV BAR ─────────────────────────────────── */
        .admin-topbar {
            background: linear-gradient(135deg, #1a1d2e 0%, #16213e 100%);
            border-bottom: 1px solid rgba(99,102,241,.25);
            padding: 0 2rem;
            height: 64px;
            display: flex;
            align-items: center;
            justify-content: space-between;
            position: sticky;
            top: 0;
            z-index: 100;
            box-shadow: 0 4px 24px rgba(0,0,0,.4);
        }
        .admin-topbar .brand {
            display: flex;
            align-items: center;
            gap: .75rem;
            text-decoration: none;
        }
        .admin-topbar .brand-icon {
            width: 36px; height: 36px;
            background: linear-gradient(135deg,#6366f1,#8b5cf6);
            border-radius: 10px;
            display: flex; align-items: center; justify-content: center;
            font-size: 1.1rem; color: #fff;
        }
        .admin-topbar .brand-text {
            font-size: 1.15rem; font-weight: 700;
            background: linear-gradient(135deg,#a5b4fc,#c4b5fd);
            -webkit-background-clip: text; -webkit-text-fill-color: transparent;
        }
        .admin-topbar .nav-links { display: flex; gap: 1.5rem; align-items: center; }
        .admin-topbar .nav-link-item {
            color: #94a3b8; text-decoration: none; font-size: .875rem; font-weight: 500;
            transition: color .2s;
        }
        .admin-topbar .nav-link-item:hover { color: #a5b4fc; }
        .admin-topbar .admin-badge {
            background: linear-gradient(135deg,#6366f1,#8b5cf6);
            color: #fff; padding: .25rem .75rem; border-radius: 20px;
            font-size: .75rem; font-weight: 600; letter-spacing: .5px;
        }

        /* ── PAGE WRAPPER ────────────────────────────────── */
        .admin-page {
            max-width: 1300px;
            margin: 0 auto;
            padding: 2.5rem 1.5rem 4rem;
        }

        /* ── PAGE HEADER ─────────────────────────────────── */
        .page-header {
            margin-bottom: 2.5rem;
        }
        .page-header h1 {
            font-size: 2rem; font-weight: 700;
            background: linear-gradient(135deg,#e2e8f0,#a5b4fc);
            -webkit-background-clip: text; -webkit-text-fill-color: transparent;
            margin-bottom: .35rem;
        }
        .page-header p { color: #64748b; font-size: .9rem; }

        /* ── STAT CARDS ──────────────────────────────────── */
        .stats-grid {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(220px, 1fr));
            gap: 1.25rem;
            margin-bottom: 2.5rem;
        }
        .stat-card {
            background: linear-gradient(135deg, #1e2235 0%, #1a1d2e 100%);
            border: 1px solid rgba(99,102,241,.18);
            border-radius: 16px;
            padding: 1.5rem;
            position: relative;
            overflow: hidden;
            transition: transform .2s, box-shadow .2s;
        }
        .stat-card:hover { transform: translateY(-3px); box-shadow: 0 12px 40px rgba(99,102,241,.2); }
        .stat-card::before {
            content: '';
            position: absolute; top: -40px; right: -40px;
            width: 120px; height: 120px;
            border-radius: 50%;
            opacity: .12;
        }
        .stat-card.orders::before  { background: #6366f1; }
        .stat-card.revenue::before { background: #10b981; }
        .stat-card.customers::before { background: #f59e0b; }

        .stat-icon {
            width: 44px; height: 44px; border-radius: 12px;
            display: flex; align-items: center; justify-content: center;
            font-size: 1.2rem; margin-bottom: 1rem;
        }
        .stat-card.orders .stat-icon   { background: rgba(99,102,241,.15); color: #818cf8; }
        .stat-card.revenue .stat-icon  { background: rgba(16,185,129,.15); color: #34d399; }
        .stat-card.customers .stat-icon { background: rgba(245,158,11,.15); color: #fbbf24; }

        .stat-label { font-size: .78rem; color: #64748b; text-transform: uppercase; letter-spacing: .8px; margin-bottom: .4rem; }
        .stat-value { font-size: 1.9rem; font-weight: 700; color: #f1f5f9; line-height: 1; }
        .stat-value.rupee::before { content: '₹'; font-size: 1.2rem; color: #94a3b8; vertical-align: super; margin-right: 2px; }

        /* ── TABLE CARD ──────────────────────────────────── */
        .table-card {
            background: linear-gradient(135deg, #1e2235 0%, #1a1d2e 100%);
            border: 1px solid rgba(99,102,241,.18);
            border-radius: 18px;
            overflow: hidden;
        }
        .table-card-header {
            padding: 1.4rem 1.75rem;
            border-bottom: 1px solid rgba(99,102,241,.15);
            display: flex; align-items: center; justify-content: space-between;
        }
        .table-card-header h2 { font-size: 1.05rem; font-weight: 600; color: #e2e8f0; }
        .table-card-header .count-badge {
            background: rgba(99,102,241,.15); color: #a5b4fc;
            padding: .2rem .7rem; border-radius: 20px; font-size: .78rem; font-weight: 600;
        }

        /* Search bar */
        .search-wrap { padding: 1rem 1.75rem; border-bottom: 1px solid rgba(99,102,241,.1); }
        .search-input {
            width: 100%; max-width: 340px;
            background: rgba(255,255,255,.05);
            border: 1px solid rgba(99,102,241,.25);
            border-radius: 10px;
            padding: .55rem 1rem .55rem 2.4rem;
            color: #e2e8f0;
            font-size: .875rem;
            outline: none;
            background-image: url("data:image/svg+xml,%3Csvg xmlns='http://www.w3.org/2000/svg' width='14' height='14' fill='%2364748b' viewBox='0 0 16 16'%3E%3Cpath d='M11.742 10.344a6.5 6.5 0 1 0-1.397 1.398h-.001c.03.04.062.078.098.115l3.85 3.85a1 1 0 0 0 1.415-1.414l-3.85-3.85a1.007 1.007 0 0 0-.115-.1zM12 6.5a5.5 5.5 0 1 1-11 0 5.5 5.5 0 0 1 11 0z'/%3E%3C/svg%3E");
            background-repeat: no-repeat;
            background-position: .75rem center;
            transition: border-color .2s, background .2s;
        }
        .search-input::placeholder { color: #475569; }
        .search-input:focus { border-color: #6366f1; background: rgba(99,102,241,.08); }

        /* Table */
        .admin-table { width: 100%; border-collapse: collapse; }
        .admin-table thead tr {
            background: rgba(99,102,241,.08);
            border-bottom: 1px solid rgba(99,102,241,.2);
        }
        .admin-table thead th {
            padding: .85rem 1.25rem;
            font-size: .72rem; text-transform: uppercase; letter-spacing: .8px;
            color: #7c87a6; font-weight: 600; text-align: left; white-space: nowrap;
        }
        .admin-table tbody tr {
            border-bottom: 1px solid rgba(255,255,255,.04);
            transition: background .15s;
        }
        .admin-table tbody tr:hover { background: rgba(99,102,241,.06); }
        .admin-table tbody tr:last-child { border-bottom: none; }
        .admin-table td { padding: 1rem 1.25rem; font-size: .875rem; color: #cbd5e1; vertical-align: middle; }

        .avatar {
            width: 36px; height: 36px; border-radius: 50%;
            background: linear-gradient(135deg,#6366f1,#8b5cf6);
            display: inline-flex; align-items: center; justify-content: center;
            font-weight: 700; font-size: .85rem; color: #fff;
            margin-right: .6rem; flex-shrink: 0;
        }
        .customer-cell { display: flex; align-items: center; }
        .customer-name { font-weight: 600; color: #e2e8f0; font-size: .875rem; }
        .customer-email { font-size: .75rem; color: #64748b; }

        .order-id { font-family: monospace; color: #a5b4fc; font-weight: 600; }

        .amount { font-weight: 600; color: #34d399; }

        .date-cell { color: #94a3b8; font-size: .82rem; }

        .items-count {
            display: inline-flex; align-items: center; justify-content: center;
            background: rgba(99,102,241,.15); color: #a5b4fc;
            width: 28px; height: 28px; border-radius: 8px; font-size: .8rem; font-weight: 600;
        }

        .btn-view {
            display: inline-flex; align-items: center; gap: .4rem;
            background: linear-gradient(135deg,#6366f1,#8b5cf6);
            color: #fff; border: none;
            padding: .45rem 1rem; border-radius: 8px;
            font-size: .8rem; font-weight: 600;
            text-decoration: none;
            transition: opacity .2s, transform .15s;
            white-space: nowrap;
        }
        .btn-view:hover { opacity: .88; transform: scale(1.03); color: #fff; text-decoration: none; }
        .btn-view svg { width: 13px; height: 13px; }

        /* Empty state */
        .empty-state {
            text-align: center; padding: 4rem 1rem;
        }
        .empty-state .icon { font-size: 3rem; margin-bottom: 1rem; opacity: .4; }
        .empty-state p { color: #64748b; font-size: .9rem; }

        /* Back link */
        .back-link {
            display: inline-flex; align-items: center; gap: .4rem;
            color: #94a3b8; text-decoration: none; font-size: .85rem;
            margin-bottom: 1.5rem;
            transition: color .2s;
        }
        .back-link:hover { color: #a5b4fc; }

        /* Scrollable table on small screens */
        .table-scroll { overflow-x: auto; }

        /* Responsive tweaks */
        @media (max-width: 640px) {
            .admin-topbar { padding: 0 1rem; }
            .admin-page { padding: 1.5rem 1rem 3rem; }
            .page-header h1 { font-size: 1.5rem; }
        }
    </style>
</head>
<body>

<!-- ── TOP NAV ─────────────────────────────────────── -->
<nav class="admin-topbar">
    <a href="${pageContext.request.contextPath}/" class="brand">
        <div class="brand-icon">🛒</div>
        <span class="brand-text">JSP Ecom</span>
    </a>
    <div class="nav-links">
        <a href="${pageContext.request.contextPath}/" class="nav-link-item">← Storefront</a>
        <a href="${pageContext.request.contextPath}/product-management" class="nav-link-item">Products</a>
        <span class="admin-badge">⚡ Admin</span>
    </div>
</nav>

<!-- ── PAGE CONTENT ───────────────────────────────── -->
<div class="admin-page">

    <a href="${pageContext.request.contextPath}/" class="back-link">
        ← Back to Storefront
    </a>

    <div class="page-header">
        <h1>Admin Dashboard</h1>
        <p>Overview of all customer orders and transactions</p>
    </div>

    <!-- ── STAT CARDS ────────────────────────────── -->
    <div class="stats-grid">
        <div class="stat-card orders">
            <div class="stat-icon">📦</div>
            <div class="stat-label">Total Orders</div>
            <div class="stat-value">${all_orders.size()}</div>
        </div>
        <div class="stat-card revenue">
            <div class="stat-icon">💰</div>
            <div class="stat-label">Total Revenue</div>
            <div class="stat-value rupee"><fmt:formatNumber value="${total_revenue}" maxFractionDigits="0"/></div>
        </div>
        <div class="stat-card customers">
            <div class="stat-icon">👥</div>
            <div class="stat-label">Unique Customers</div>
            <div class="stat-value">${total_customers}</div>
        </div>
    </div>

    <!-- ── ORDERS TABLE ───────────────────────────── -->
    <div class="table-card">
        <div class="table-card-header">
            <h2>All Customer Orders</h2>
            <span class="count-badge">${all_orders.size()} records</span>
        </div>

        <div class="search-wrap">
            <input type="text" class="search-input" id="searchInput"
                   placeholder="Search by customer name, email or order ID…">
        </div>

        <div class="table-scroll">
            <c:choose>
                <c:when test="${empty all_orders}">
                    <div class="empty-state">
                        <div class="icon">📭</div>
                        <p>No orders found yet. Orders will appear here once customers start purchasing.</p>
                    </div>
                </c:when>
                <c:otherwise>
                    <table class="admin-table" id="ordersTable">
                        <thead>
                        <tr>
                            <th>#</th>
                            <th>Order ID</th>
                            <th>Customer</th>
                            <th>Phone</th>
                            <th>Items</th>
                            <th>Total</th>
                            <th>Date</th>
                            <th>Action</th>
                        </tr>
                        </thead>
                        <tbody id="tableBody">
                        <c:forEach items="${all_orders}" var="o" varStatus="status">
                            <tr>
                                <td style="color:#475569">${status.count}</td>

                                <td><span class="order-id">#${o.id}</span></td>

                                <td>
                                    <div class="customer-cell">
                                        <div class="avatar">
                                            <c:choose>
                                                <c:when test="${not empty o.account.firstName}">
                                                    ${fn:toUpperCase(fn:substring(o.account.firstName,0,1))}
                                                </c:when>
                                                <c:otherwise>
                                                    ${fn:toUpperCase(fn:substring(o.account.username,0,1))}
                                                </c:otherwise>
                                            </c:choose>
                                        </div>
                                        <div>
                                            <div class="customer-name">
                                                <c:choose>
                                                    <c:when test="${not empty o.account.firstName or not empty o.account.lastName}">
                                                        ${o.account.firstName} ${o.account.lastName}
                                                    </c:when>
                                                    <c:otherwise>${o.account.username}</c:otherwise>
                                                </c:choose>
                                            </div>
                                            <div class="customer-email">${o.account.email}</div>
                                        </div>
                                    </div>
                                </td>

                                <td>${not empty o.account.phone ? o.account.phone : '—'}</td>

                                <td>
                                    <span class="items-count">${o.cartProducts.size()}</span>
                                </td>

                                <td><span class="amount">₹<fmt:formatNumber value="${o.total}" maxFractionDigits="2"/></span></td>

                                <td><span class="date-cell">${o.date}</span></td>

                                <td>
                                    <a href="${pageContext.request.contextPath}/order-detail?order-id=${o.id}"
                                       class="btn-view">
                                        <svg viewBox="0 0 16 16" fill="currentColor"><path d="M8 2a6 6 0 1 0 0 12A6 6 0 0 0 8 2zm0 1a5 5 0 1 1 0 10A5 5 0 0 1 8 3zm.5 3.5a.5.5 0 0 0-1 0v1.5H6a.5.5 0 0 0 0 1h1.5V10.5a.5.5 0 0 0 1 0V9H10a.5.5 0 0 0 0-1H8.5V6.5z"/></svg>
                                        View Detail
                                    </a>
                                </td>
                            </tr>
                        </c:forEach>
                        </tbody>
                    </table>
                </c:otherwise>
            </c:choose>
        </div>
    </div>

</div>

<script src="${pageContext.request.contextPath}/static/js/jquery-3.3.1.min.js?v=20260506"></script>
<script>
    // Live search
    document.getElementById('searchInput').addEventListener('input', function () {
        const val = this.value.toLowerCase();
        document.querySelectorAll('#tableBody tr').forEach(function (row) {
            row.style.display = row.textContent.toLowerCase().includes(val) ? '' : 'none';
        });
    });
</script>
</body>
</html>
