(require 'ox-publish)

(defvar my/blog-root (expand-file-name "~/blog/"))

(defun my/blog-index-entry (entry _style project)
  "Format one post on the index page as DATE LINK."
  (format "%s [[file:%s][%s]]"
          (format-time-string "%Y-%m-%d" (org-publish-find-date entry project))
          entry
          (org-publish-find-title entry project)))

(setq org-publish-project-alist
      `(("blog-posts"
         :base-directory ,(concat my/blog-root "posts/")
         :base-extension "org"
         :publishing-directory ,(concat my/blog-root "docs/")
         :publishing-function org-html-publish-to-html

         ;; generated index page
         :auto-sitemap t
         :sitemap-filename "index.org"
         :sitemap-title "My blog"
         :sitemap-style list
         :sitemap-sort-files anti-chronologically
         :sitemap-format-entry my/blog-index-entry

         ;; shared stuff
         :html-head "<link rel='stylesheet' href='https://fonts.googleapis.com/css2?family=Fira+Code&family=Fira+Sans:ital,wght@0,400;0,600;1,400&display=swap'>
<link rel='stylesheet' href='style.css'>"
         :html-metadata-timestamp-format "%Y-%m-%d"
         :html-preamble "<nav><a href='index.html'>My blog</a> <span>%d</span></nav>"
         :html-postamble nil)

        ("blog-static"
         :base-directory ,(concat my/blog-root "static/")
         :base-extension "css\\|js\\|png\\|jpg\\|svg"
         :recursive t
         :publishing-directory ,(concat my/blog-root "docs/")
         :publishing-function org-publish-attachment)

        ("blog" :components ("blog-posts" "blog-static"))))
