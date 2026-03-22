<%-- 
    Document   : home
    Created on : Oct 17, 2025, 8:53:27 AM
    Author     : OS
--%>

<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="vi">
    <head>
        <meta charset="UTF-8">
        <meta name="viewport" content="width=device-width, initial-scale=1.0">
        <title>Shop Acc Roblox</title>

        <!-- CSS ngoài -->
        <link rel="stylesheet" href="styles.css">
    </head>

    <body>
        <c:if test="${not empty mess}">
            <div class="message-box message-success">${mess}</div>
        </c:if>
        <div class="wrapper">
            <!-- Header -->
            <jsp:include page="header.jsp" />
            <!-- Hero Slider -->
            <!-- Hero (Slider 3 ảnh) -->
            <section class="hero-slider">
                <div class="slides">
                    <div class="slide active">
                        <img src="https://sf-static.upanhlaylink.com/img/image_2025110767d3ad62029d1eecdca8ab833cf9ccd0.jpg" alt="Slide 1">
                    </div>
                    <div class="slide">
                        <img src="https://sf-static.upanhlaylink.com/img/image_20251111f25e93ef86ae44c796626e1204a5ec16.jpg" alt="Slide 2">
                    </div>
                    <div class="slide">
                        <img src="https://sf-static.upanhlaylink.com/img/image_20251111913cc60bbc82e0ee46ac28722658aa9d.jpg" alt="Slide 3">
                    </div>
                </div>

                <!-- Nút điều hướng -->
                <button class="prev">&#10094;</button>
                <button class="next">&#10095;</button>

                <!-- Dấu tròn chuyển slide -->
                <div class="dots">
                    <span class="dot active" data-index="0"></span>
                    <span class="dot" data-index="1"></span>
                    <span class="dot" data-index="2"></span>
                </div>
            </section>


            <!-- Products -->
            <div class="content">
                <section class="products">
                    <h2>Đáng chú ý</h2>
                    <div class="product-list2">
                        <div class="product-card2">
                            <img src="https://wallpapers.com/images/hd/roblox-pictures-kr9dxy2z296bf7b9.jpg" alt="Acc Roblox 1">
                            <h3>Top 5 Acc rẻ nhất</h3>
                            <p>Acc Roblox, LMHT, Miniworld ngon-bổ-rẻ</p>
                            <p class="price">xem chi tiết ngay</p>
                            <form action="home_special" method="post">
                                <button type="submit" name="category" value="cheap">Xem chi tiết</button>
                            </form>
                        </div>

                        <div class="product-card2">
                            <img src="https://www.pngplay.com/wp-content/uploads/12/Roblox-Pictures-PNG-Photos.png" alt="Acc Roblox 2">
                            <h3>Acc được thêm gần đây</h3>
                            <p>Shop luôn coi chữ tín lên đầu</p>
                            <p class="price">xem chi tiết ngay</p>
                            <form action="home_special" method="post">
                                <button type="submit" name="category" value="new">Xem chi tiết</button>
                            </form>
                        </div>
                    </div>
                </section>
            </div>
            <!-- Feedback Section -->
            <section class="homefb-section">
                <h2>Phản hồi từ khách hàng</h2>

                <div class="homefb-list">
                    <c:if test="${not empty homeFbList}">
                        <c:forEach var="fb" items="${homeFbList}">
                            <div class="homefb-card">
                                <div class="homefb-stars">
                                    <c:forEach begin="1" end="${fb.rating}">★</c:forEach>
                                    </div>
                                    <p class="homefb-comment">"${fb.comment}"</p>
                                <span class="homefb-user">- ${fb.user.username}</span>
                            </div>
                        </c:forEach>
                    </c:if>
                </div>

                <div class="homefb-more">
                    <form action="display_feedback" method="get">
                        <button type="submit" class="homefb-btn-more">Xem thêm phản hồi</button>
                    </form>
                </div>

                <div class="feedback-form">
                    <h3>Gửi phản hồi của bạn</h3>
                    <form action="add_feedback" method="post">
                        <label>Đánh giá của bạn:</label>
                        <div class="star-rating">
                            <input type="radio" id="star5" name="rating" value="5" required /><label for="star5">★</label>
                            <input type="radio" id="star4" name="rating" value="4" /><label for="star4">★</label>
                            <input type="radio" id="star3" name="rating" value="3" /><label for="star3">★</label>
                            <input type="radio" id="star2" name="rating" value="2" /><label for="star2">★</label>
                            <input type="radio" id="star1" name="rating" value="1" /><label for="star1">★</label>
                        </div>

                        <textarea name="comment" rows="4" placeholder="Viết cảm nhận của bạn..." required></textarea>
                        <button type="submit">Gửi phản hồi</button>
                    </form>
                </div>
            </section>


            <!-- Footer -->
            <jsp:include page="footer.jsp" />
        </div>

        <!-- JavaScript -->
        <script>
            const slides = document.querySelectorAll('.slide');
            const dots = document.querySelectorAll('.dot');
            let current = 0;

            function showSlide(index) {
                slides.forEach((slide, i) => {
                    slide.classList.toggle('active', i === index);
                });
                dots.forEach((dot, i) => {
                    dot.classList.toggle('active', i === index);
                });
                current = index;
            }

// Nút next / prev
            document.querySelector('.next').onclick = () => showSlide((current + 1) % slides.length);
            document.querySelector('.prev').onclick = () => showSlide((current - 1 + slides.length) % slides.length);

// Click dot
            dots.forEach(dot => dot.onclick = () => showSlide(parseInt(dot.dataset.index)));

// Tự động chuyển slide mỗi 5s
            setInterval(() => showSlide((current + 1) % slides.length), 5000);

// Hiển thị slide đầu tiên
            showSlide(0);
        </script>

    </body>
</html>

