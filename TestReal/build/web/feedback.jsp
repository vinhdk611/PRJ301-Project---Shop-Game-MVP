<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>

<!DOCTYPE html>
<html lang="vi">
    <head>
        <meta charset="UTF-8" />
        <title>Phản hồi khách hàng</title>
        <link rel="stylesheet" href="styles.css" />
    </head>
    <body>
        <div class="wrapper">
            <jsp:include page="header.jsp" />

            <!-- Thông báo -->
            <c:if test="${not empty mess}">
                <div class="message-box message-success">${mess}</div>
            </c:if>

            <section class="feedback-section">
                <h2>Phản hồi của khách hàng</h2>

                <!-- Danh sách tất cả feedback -->
                <c:if test="${not empty feedbackList}">
                    <div class="featured-feedbacks">
                        <c:forEach var="fb" items="${feedbackList}">
                            <div class="feedback-card">
                                <div class="feedback-user">
                                    <img src="${fb.user.avt}" alt="avatar" />
                                </div>
                                <div class="feedback-content">
                                    <div class="feedback-header">
                                        <div class="name">${fb.user.username}</div>
                                        <div class="feedback-date">${fb.created_at}</div>
                                    </div>

                                    <div class="stars">
                                        <c:forEach var="i" begin="1" end="5">
                                            <c:choose>
                                                <c:when test="${i <= fb.rating}">★</c:when>
                                                <c:otherwise>☆</c:otherwise>
                                            </c:choose>
                                        </c:forEach>
                                    </div>

                                    <p class="feedback-comment">${fb.comment}</p>

                                    <c:if test="${sessionScope.user != null && sessionScope.user.isAdmin}">
                                        <div class="feedback-actions">
                                            <!-- Xóa feedback -->
                                            <form action="delete_feedback" method="post" style="display:inline;">
                                                <input type="hidden" name="feedback_id" value="${fb.feedback_id}" />
                                                <button type="submit" class="btn-delete">🗑 Xóa</button>
                                            </form>

                                            <!-- Duyệt feedback -->
                                            <form action="approved_feedback" method="post" style="display:inline;">
                                                <input type="hidden" name="feedback_id" value="${fb.feedback_id}" />
                                                <input type="hidden" name="is_approved" value="${!fb.is_approved}" />
                                                <c:choose>
                                                    <c:when test="${fb.is_approved}">
                                                        <button type="submit" class="btn-status btn-approved">Đã duyệt ✅</button>
                                                    </c:when>
                                                    <c:otherwise>
                                                        <button type="submit" class="btn-status btn-not-approved">Chưa duyệt ⏳</button>
                                                    </c:otherwise>
                                                </c:choose>
                                            </form>

                                            <!-- Thêm vào Home (chỉ khi đã duyệt) -->
                                            <c:if test="${fb.is_approved and not fb.is_home}">
                                                <form action="add_to_home" method="post" style="display:inline;">
                                                    <input type="hidden" name="feedback_id" value="${fb.feedback_id}" />
                                                    <button type="submit" class="btn-approve">⭐ Thêm vào Home</button>
                                                </form>
                                            </c:if>
                                        </div>
                                    </c:if>
                                </div> <!-- /.feedback-content -->
                            </div> <!-- /.feedback-card -->
                        </c:forEach>
                    </div> <!-- /.featured-feedbacks -->
                </c:if>

                <!-- Form gửi feedback -->
                <div class="feedback-form">
                    <h3>Gửi phản hồi của bạn</h3>
                    <form action="add_feedback" method="get">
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

                <!-- Feedback hiển thị trên Home (chỉ admin) -->
                <c:if test="${sessionScope.user != null && sessionScope.user.isAdmin}">
                    <section class="home-feedback-section">
                        <h2>Các phản hồi hiển thị trên Home</h2>

                        <c:if test="${not empty homeFbList}">
                            <div class="featured-feedbacks">
                                <c:forEach var="fb" items="${homeFbList}">
                                    <div class="feedback-card">
                                        <div class="feedback-user">
                                            <img src="${fb.user.avt}" alt="avatar" />
                                        </div>
                                        <div class="feedback-content">
                                            <div class="feedback-header">
                                                <div class="name">${fb.user.username}</div>
                                                <div class="feedback-date">${fb.created_at}</div>
                                            </div>

                                            <div class="stars">
                                                <c:forEach var="i" begin="1" end="5">
                                                    <c:choose>
                                                        <c:when test="${i <= fb.rating}">★</c:when>
                                                        <c:otherwise>☆</c:otherwise>
                                                    </c:choose>
                                                </c:forEach>
                                            </div>

                                            <p class="feedback-comment">${fb.comment}</p>

                                            <div class="feedback-actions">
                                                <!-- Xóa khỏi Home -->
                                                <form action="remove_from_home" method="post" style="display:inline;">
                                                    <input type="hidden" name="feedback_id" value="${fb.feedback_id}" />
                                                    <button type="submit" class="btn-delete">❌ Xóa khỏi Home</button>
                                                </form>
                                            </div>
                                        </div> <!-- /.feedback-content -->
                                    </div> <!-- /.feedback-card -->
                                </c:forEach>
                            </div>
                        </c:if>
                    </section>
                </c:if>

                <!-- Nút quay về Home -->
                <div class="feedback-more">
                    <button class="btn-more-feedback" onclick="window.location.href = 'main_home'">← Quay về trang chủ</button>
                </div>
            </section>

            <jsp:include page="footer.jsp" />
        </div>
    </body>
</html>
