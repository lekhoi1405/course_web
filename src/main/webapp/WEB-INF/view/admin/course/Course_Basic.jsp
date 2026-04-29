<%@page contentType="text/html" pageEncoding="UTF-8"%> <%@ taglib prefix="c"
uri="http://java.sun.com/jsp/jstl/core"%> <%@taglib
uri="http://www.springframework.org/tags/form" prefix="form"%><%@ taglib
uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt" %>
<!DOCTYPE html>
<html lang="en">
  <head>
    <meta charset="utf-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1" />
    <title>Create New Course - EduLearn</title>
    <link rel="stylesheet" href="/css/style.css" />
    <script src="https://ajax.googleapis.com/ajax/libs/jquery/3.7.1/jquery.min.js"></script>
  </head>
  <body>
    <!-- header start -->
    <jsp:include page="../layout/header.jsp" />
    <!-- header end -->

    <main class="create-course-page">
      <div class="content">
        <!-- Page Header -->
        <div class="create-course-form">
          <form:form
            method="post"
            action="/client/tutor/course/add/basicInfor"
            modelAttribute="courseDTO"
            enctype="multipart/form-data"
          >
            <jsp:include page="../layout/banner.jsp" />
            <!-- Tab Navigation -->
            <div class="create-course-tabs">
              <a
                href="/admin/course/view/${courseDTO.courseId}"
                style="text-decoration: none"
                class="create-tab active"
                >Basic Info</a
              >
              <a
                href="/admin/course/view/curriculum/${courseDTO.courseId}"
                style="text-decoration: none"
                class="create-tab"
              >
                Curriculum
              </a>
              <a
                href="/admin/course/view/settings/${courseDTO.courseId}"
                style="text-decoration: none"
                class="create-tab"
              >
                Settings
              </a>
            </div>

            <!-- Form Content -->
            <form:hidden path="courseId" />
            <!-- Course Information Section -->
            <div class="form-section">
              <h2 class="section-title">Course Information</h2>

              <!-- Course Title -->

              <div class="form-group">
                <label for="courseTitle" class="form-label"
                  >Course Title *</label
                >
                <form:input
                  type="text"
                  id="courseTitle"
                  class="form-input"
                  placeholder="e.g., Complete React Developer Course 2024"
                  path="courseTitle"
                  readonly="true"
                />
              </div>

              <!-- Description -->
              <div class="form-group">
                <label for="courseDescription" class="form-label"
                  >Description *</label
                >
                <form:textarea
                  id="courseDescription"
                  class="form-textarea"
                  rows="4"
                  placeholder="Write a comprehensive description of your course..."
                  path="courseDesc"
                  readonly="true"
                />
              </div>

              <!-- Thumbnail Upload -->
              <div class="form-group">
                <label class="form-label">Thumbnail *</label>

                <div class="upload-area" id="uploadAreaClickable">
                  <input
                    type="hidden"
                    name="thumbnailUrl"
                    value="${courseDTO.thumbnailUrl}"
                  />

                  <c:choose>
                    <c:when test="${not empty courseDTO.thumbnailUrl}">
                      <img
                        src="/images/courseThumbnail/${courseDTO.thumbnailUrl}"
                        alt="Thumbnail"
                        class="upload-icon"
                        id="previewImage"
                        style="
                          width: 100%;
                          height: auto;
                          max-height: 300px;
                          object-fit: contain;
                          border-radius: 8px;
                          display: block;
                        "
                      />

                      <p class="upload-text" style="display: none">
                        <span>Click to change image</span>
                      </p>
                      <p class="upload-info" style="display: none">
                        PNG, JPG up to 10MB
                      </p>
                    </c:when>

                    <c:otherwise>
                      <img
                        src="/images/addCourse/icon_upload.svg"
                        alt="Upload"
                        class="upload-icon"
                        width="48"
                        height="48"
                        id="previewImage"
                      />

                      <p class="upload-text">
                        <span>Click to upload image</span>
                      </p>
                      <p class="upload-info">
                        PNG, JPG up to 10MB (Recommended: 1280x720px)
                      </p>
                    </c:otherwise>
                  </c:choose>

                  <input
                    type="file"
                    class="form-control"
                    id="imageInput"
                    accept=".png,.jpg,.jpeg"
                    style="display: none"
                    name="thumbnail"
                    readonly="true"
                  />
                </div>
              </div>
            </div>

            <!-- What You'll Learn Section -->
            <div class="form-section">
              <h2 class="section-title">What You'll Learn</h2>

              <div class="learning-objectives">
                <c:if test="${not empty courseDTO.targets}">
                  <c:forEach
                    var="target"
                    items="${courseDTO.targets}"
                    varStatus="status"
                  >
                    <div class="form-group">
                      <input
                        type="text"
                        class="form-input"
                        name="targets"
                        value="${target}"
                        placeholder="e.g., Build modern React applications from scratch"
                        readonly="true"
                      />
                    </div>
                  </c:forEach>
                </c:if>

                <c:if test="${empty courseDTO.targets}">
                  <div class="form-group">
                    <input
                      type="text"
                      class="form-input"
                      name="targets"
                      placeholder="e.g., Build modern React applications from scratch"
                      readonly="true"
                    />
                  </div>
                </c:if>
              </div>
            </div>

            <!-- Prerequisites Section -->
            <div class="form-section">
              <h2 class="section-title">Prerequisites</h2>

              <div class="prerequisites">
                <c:if test="${not empty courseDTO.prerequisites}">
                  <c:forEach
                    var="pre"
                    items="${courseDTO.prerequisites}"
                    varStatus="status"
                  >
                    <div class="form-group">
                      <input
                        type="text"
                        class="form-input"
                        name="prerequisites"
                        value="${pre}"
                        placeholder="e.g., Basic knowledge of HTML, CSS, and JavaScript"
                        readonly="true"
                      />
                    </div>
                  </c:forEach>
                </c:if>

                <c:if test="${empty courseDTO.prerequisites}">
                  <div class="form-group">
                    <input
                      type="text"
                      class="form-input"
                      name="prerequisites"
                      placeholder="e.g., Basic knowledge of HTML, CSS, and JavaScript"
                      readonly="true"
                    />
                  </div>
                </c:if>
              </div>
            </div>
          </form:form>
        </div>
      </div>
    </main>

    <!-- footer start -->
    <jsp:include page="../layout/footer.jsp" />
    <!-- footer end -->
  </body>
</html>
