<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<% response.setHeader("Cache-Control", "no-cache, no-store, must-revalidate"); %>

<!DOCTYPE html>
<html lang="en">
<jsp:include page="templates/head.jsp"/>

<body>
<div class="site-wrap">
    <jsp:include page="templates/header.jsp"/>

    <div class="bg-light py-3">
        <div class="container">
            <div class="row">
                <div class="col-md-12 mb-0"><a href="${pageContext.request.contextPath}/">Home</a> <span class="mx-2 mb-0">/</span> <strong
                        class="text-black">${product.name}</strong></div>
            </div>
        </div>
    </div>

    <div class="site-section">
        <div class="container">
            <div class="row">
                <div class="col-md-6">
                    <img src="${product.imageSource}" alt="Image" class="img-fluid"
                        onerror="this.onerror=null; this.src='static/images/puma-rcb-jersey.png';">
                </div>

                <div class="col-md-6">
                    <h2 class="text-black">${product.name}</h2>

                    <p>${product.description}</p>

                    <p><strong class="text-primary h4">₹${product.price}</strong></p>

                    <form id="add-to-cart-form" action="${pageContext.request.contextPath}/cart" method="get">
                        <input name="product-id" value="${product.id}" type="hidden">

                        <%-- Show size selector only for clothing categories (Men=1, Women=2, Children=3) --%>
                        <c:set var="catName" value="${product.category.name}" />
                        <c:if test="${catName == 'Men' || catName == 'Women' || catName == 'Children'}">
                            <div class="mb-4">
                                <label class="text-black font-weight-bold d-block mb-2">Select Size <span class="text-danger">*</span></label>
                                <div class="size-selector d-flex flex-wrap" style="gap: 10px;">
                                    <c:forEach var="sz" items="S,M,L,XL,XXL">
                                        <label class="size-option" style="cursor:pointer;">
                                            <input type="radio" name="size" value="${sz}" class="d-none size-radio">
                                            <span class="size-btn btn btn-outline-secondary btn-sm"
                                                  style="min-width:52px; font-weight:600; letter-spacing:1px; transition: all .2s;">
                                                ${sz}
                                            </span>
                                        </label>
                                    </c:forEach>
                                </div>
                                <div id="size-error" class="text-danger mt-1" style="display:none; font-size:0.875rem;">
                                    ⚠ Please select a size before adding to cart.
                                </div>
                            </div>
                        </c:if>

                        <div class="mb-3">
                            <div class="input-group mb-3" style="max-width: 200px;">
                                <div class="input-group-prepend">
                                    <button class="btn btn-outline-primary js-btn-minus" type="button">&minus;</button>
                                </div>

                                <input id="quantity" name="quantity" type="text" class="form-control text-center"
                                       value="1" placeholder="" aria-label="Example text with button addon"
                                       aria-describedby="button-addon1" style="max-width: 50px">

                                <div class="input-group-append">
                                    <button class="btn btn-outline-primary js-btn-plus" type="button">&plus;</button>
                                </div>

                                <label for="quantity" class="form-label text-black">
                                    Available products: ${product.amount}
                                </label>
                            </div>
                        </div>

                        <p>
                            <button type="submit" id="add-to-cart-btn" class="buy-now btn btn-sm btn-primary" ${disabled}>
                                Add To Cart
                            </button>
                        </p>
                    </form>

                    <style>
                        .size-radio:checked + .size-btn {
                            background-color: #007bff;
                            color: #fff;
                            border-color: #007bff;
                        }
                        .size-btn:hover {
                            background-color: #e9f0fb;
                            border-color: #007bff;
                            color: #007bff;
                        }
                    </style>

                    <script>
                        // Highlight selected size button
                        document.querySelectorAll('.size-radio').forEach(function(radio) {
                            radio.addEventListener('change', function() {
                                document.getElementById('size-error').style.display = 'none';
                            });
                        });

                        // Validate size is chosen before submitting (only if size buttons exist)
                        document.getElementById('add-to-cart-form').addEventListener('submit', function(e) {
                            var radios = document.querySelectorAll('.size-radio');
                            if (radios.length > 0) {
                                var selected = document.querySelector('.size-radio:checked');
                                if (!selected) {
                                    e.preventDefault();
                                    document.getElementById('size-error').style.display = 'block';
                                }
                            }
                        });
                    </script>
                </div>
            </div>

            <c:if test="${alert}">
                <div class="row justify-content-center mt-3">
                    <div class="alert alert-danger d-flex justify-content-center" role="alert"
                         data-aos="fade-up" style="max-width: 800px; min-width: 600px">
                        <strong class="font-weight-bold">
                            There are only ${product.amount} available in stock!
                        </strong>
                    </div>
                </div>
            </c:if>
        </div>
    </div>

    <jsp:include page="templates/featured-products.jsp"/>

    <jsp:include page="templates/footer.jsp"/>
</div>

<jsp:include page="templates/scripts.jsp"/>
</body>
</html>
