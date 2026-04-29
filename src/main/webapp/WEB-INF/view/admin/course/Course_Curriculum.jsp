<%@page contentType="text/html" pageEncoding="UTF-8"%> <%@ taglib prefix="c"
uri="http://java.sun.com/jsp/jstl/core"%> <%@ taglib
uri="http://www.springframework.org/tags/form" prefix="form"%> <%@ taglib
uri="http://java.sun.com/jsp/jstl/functions" prefix="fn" %>

<!DOCTYPE html>
<html lang="en">
  <head>
    <meta charset="utf-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1" />
    <title>Create New Course - Curriculum</title>
    <link rel="stylesheet" href="/css/style.css" />
    <script src="https://ajax.googleapis.com/ajax/libs/jquery/3.7.1/jquery.min.js"></script>

    <style>
      .force-hide {
        display: none !important;
      }
      .force-show-flex {
        display: flex !important;
      }
      /* Style cho tên file khi đã upload */
      .file-uploaded {
        color: #28a745;
        font-weight: bold;
      }
    </style>
  </head>
  <body>
    <jsp:include page="../layout/header.jsp" />

    <main class="create-course-page">
      <div class="content">
        <div class="curriculum-content">
          <form:form
            action="/client/tutor/course/add/curriculum"
            method="post"
            modelAttribute="courseDTO"
            enctype="multipart/form-data"
          >
            <button
              type="submit"
              onclick="return false;"
              style="display: none"
            ></button>

            <jsp:include page="../layout/banner.jsp" />

            <div class="create-course-tabs">
              <a
                href="/admin/course/view/${courseDTO.courseId}"
                style="text-decoration: none"
                class="create-tab"
                >Basic Info</a
              >
              <a
                href="/admin/course/view/curriculum/${courseDTO.courseId}"
                style="text-decoration: none"
                class="create-tab active"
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

            <form:hidden path="courseId" />

            <div class="curriculum-header">
              <div class="curriculum-title-section">
                <h2 class="curriculum-title">Course Curriculum</h2>
                <p class="curriculum-subtitle">Organize your course content</p>
              </div>
            </div>

            <c:choose>
              <c:when test="${not empty courseDTO.sectionDTOs}">
                <c:set var="emptyClass" value="force-hide" />
                <c:set var="listClass" value="force-show-flex" />
              </c:when>
              <c:otherwise>
                <c:set var="emptyClass" value="force-show-flex" />
                <c:set var="listClass" value="force-hide" />
              </c:otherwise>
            </c:choose>

            <div class="curriculum-empty-state ${emptyClass}" id="emptyState">
              <img
                src="/images/addCourse/icon_videosection.svg"
                class="empty-icon"
              />
              <h3 class="empty-title">No sections yet</h3>
              <p class="empty-subtitle">
                Get started by adding your first section
              </p>
            </div>

            <div class="curriculum-sections ${listClass}" id="sectionsList">
              <c:forEach
                items="${courseDTO.sectionDTOs}"
                var="section"
                varStatus="secStatus"
              >
                <div
                  class="curriculum-section-item"
                  id="section-div-${secStatus.index}"
                >
                  <div class="section-header-row">
                    <div class="section-drag">
                      <img src="/images/addCourse/icon_move.svg" width="20" />
                    </div>

                    <input
                      type="text"
                      class="section-title-input"
                      name="sectionDTOs[${secStatus.index}].title"
                      value="${section.title}"
                      placeholder="Enter section title"
                    />
                    </div>
                  </div>

                  <div
                    class="section-lessons"
                    id="section-${secStatus.index}-lessons"
                  >
                    <c:forEach
                      items="${section.lessons}"
                      var="lesson"
                      varStatus="lessonStatus"
                    >
                      <div
                        class="lesson-card"
                        id="lesson-div-${secStatus.index}-${lessonStatus.index}"
                      >
                        <div class="lesson-header">
                          <div class="lesson-drag">
                            <img
                              src="/images/addCourse/icon_move.svg"
                              width="16"
                            />
                          </div>

                          <input
                            type="text"
                            class="lesson-title-input"
                            name="sectionDTOs[${secStatus.index}].lessons[${lessonStatus.index}].title"
                            value="${lesson.title}"
                            placeholder="Enter lesson title"
                          />

                          <input
                            type="hidden"
                            name="sectionDTOs[${secStatus.index}].lessons[${lessonStatus.index}].videoFileUrl"
                            value="${lesson.videoFileUrl}"
                          />

                          <input
                            type="hidden"
                            name="sectionDTOs[${secStatus.index}].lessons[${lessonStatus.index}].docFileUrl"
                            value="${lesson.docFileUrl}"
                          />
                        </div>

                        <div class="lesson-content-row">
                          <div class="lesson-upload-box">
                            <div class="upload-box-header">
                              <img
                                src="/images/addCourse/icon_videolesson.svg"
                                width="16"
                              />
                              <span>Video</span>
                            </div>
                            <div
                              class="upload-box-area"
                            >
                              <c:choose>
                                <c:when test="${not empty lesson.videoFileUrl}">
                                  <span class="file-name file-uploaded"
                                    >${lesson.videoFileUrl}</span
                                  >
                                </c:when>
                                <c:otherwise>
                                  <span class="file-name">Upload video</span>
                                </c:otherwise>
                              </c:choose>

                              <input
                                type="file"
                                name="sectionDTOs[${secStatus.index}].lessons[${lessonStatus.index}].videoFile"
                                accept="video/*"
                                style="display: none"
                              />
                            </div>
                          </div>

                          <div class="lesson-upload-box">
                            <div class="upload-box-header">
                              <img
                                src="/images/addCourse/icon_document.svg"
                                width="16"
                              />
                              <span>Document</span>
                            </div>
                            <div
                              class="upload-box-area"
                            >
                              <c:choose>
                                <c:when test="${not empty lesson.docFileUrl}">
                                  <span class="file-name file-uploaded"
                                    >${lesson.docFileUrl}</span
                                  >
                                </c:when>
                                <c:otherwise>
                                  <span class="file-name">Upload document</span>
                                </c:otherwise>
                              </c:choose>

                              <input
                                type="file"
                                name="sectionDTOs[${secStatus.index}].lessons[${lessonStatus.index}].docFile"
                                accept=".pdf,.doc,.docx"
                                style="display: none"
                              />
                            </div>
                          </div>

                        </div>
                      </div>
                    </c:forEach>
                  </div>

                  <c:choose>
                    <c:when test="${not empty section.lessons}">
                      <c:set
                        var="lessonCount"
                        value="${fn:length(section.lessons)}"
                      />
                    </c:when>
                    <c:otherwise>
                      <c:set var="lessonCount" value="0" />
                    </c:otherwise>
                  </c:choose>
                  <input
                    type="hidden"
                    id="lesson-counter-${secStatus.index}"
                    value="${lessonCount - 1}"
                  />
                </div>
              </c:forEach>
            </div>
          </form:form>
        </div>
      </div>
    </main>

    <jsp:include page="../layout/footer.jsp" />
  </body>
</html>
