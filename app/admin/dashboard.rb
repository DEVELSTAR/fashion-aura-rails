# frozen_string_literal: true
ActiveAdmin.register_page "Dashboard" do
  menu priority: 1, label: proc { I18n.t("active_admin.dashboard") }

  content title: proc { I18n.t("active_admin.dashboard") } do
    # Add custom CSS for better styling
    style do
      raw <<~CSS
        .dashboard-stats {
          display: grid;
          grid-template-columns: repeat(auto-fit, minmax(200px, 1fr));
          gap: 20px;
          margin-bottom: 30px;
        }
        
        .stat-card {
          background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
          color: white;
          padding: 20px;
          border-radius: 12px;
          text-align: center;
          box-shadow: 0 4px 6px rgba(0, 0, 0, 0.1);
          transition: transform 0.2s;
        }
        
        .stat-card:hover {
          transform: translateY(-2px);
        }
        
        .stat-number {
          font-size: 2.5em;
          font-weight: bold;
          margin-bottom: 5px;
        }
        
        .stat-label {
          font-size: 1.1em;
          opacity: 0.9;
        }
        
        .recent-content {
          background: white;
          border-radius: 8px;
          padding: 20px;
          box-shadow: 0 2px 4px rgba(0, 0, 0, 0.1);
        }
        
        .recent-item {
          padding: 10px 0;
          border-bottom: 1px solid #eee;
        }
        
        .recent-item:last-child {
          border-bottom: none;
        }
        
        .recent-title {
          font-weight: 600;
          color: #333;
        }
        
        .recent-meta {
          font-size: 0.9em;
          color: #666;
          margin-top: 5px;
        }
        
        .welcome-header {
          background: linear-gradient(135deg, #4facfe 0%, #00f2fe 100%);
          color: white;
          padding: 30px;
          border-radius: 12px;
          margin-bottom: 30px;
          text-align: center;
        }
        
        .welcome-title {
          font-size: 2em;
          margin-bottom: 10px;
        }
        
        .welcome-subtitle {
          font-size: 1.2em;
          opacity: 0.9;
        }
      CSS
    end

    # Welcome Section
    div class: "welcome-header" do
      h2 class: "welcome-title" do
        "👗 Fashion Aura Admin"
      end
      p class: "welcome-subtitle" do
        "Manage your fashion catalog with style"
      end
    end

    # Statistics Cards
    div class: "dashboard-stats" do
      div class: "stat-card", style: "background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);" do
        div class: "stat-number" do
          Category.count
        end
        div class: "stat-label" do
          "📂 Categories"
        end
      end

      div class: "stat-card", style: "background: linear-gradient(135deg, #f093fb 0%, #f5576c 100%);" do
        div class: "stat-number" do
          Subcategory.count
        end
        div class: "stat-label" do
          "🏷️ Subcategories"
        end
      end

      div class: "stat-card", style: "background: linear-gradient(135deg, #4facfe 0%, #00f2fe 100%);" do
        div class: "stat-number" do
          Post.count
        end
        div class: "stat-label" do
          "📝 Posts"
        end
      end

      div class: "stat-card", style: "background: linear-gradient(135deg, #43e97b 0%, #38f9d7 100%);" do
        div class: "stat-number" do
          Post.sum { |p| p.images.attachments.count }
        end
        div class: "stat-label" do
          "🖼️ Total Images"
        end
      end
    end

    # Recent Content Section
    columns do
      column do
        panel "📝 Recent Posts" do
          div class: "recent-content" do
            if Post.any?
              Post.order(created_at: :desc).limit(5).each do |post|
                div class: "recent-item" do
                  div class: "recent-title" do
                    link_to post.title, admin_post_path(post)
                  end
                  div class: "recent-meta" do
                    "#{post.subcategory&.name || 'No category'} • #{time_ago_in_words(post.created_at)} ago"
                  end
                end
              end
            else
              p "No posts yet. Create your first post!"
            end
          end
        end
      end

      column do
        panel "📂 Recent Categories" do
          div class: "recent-content" do
            if Category.any?
              Category.order(created_at: :desc).limit(5).each do |category|
                div class: "recent-item" do
                  div class: "recent-title" do
                    link_to category.name, admin_category_path(category)
                  end
                  div class: "recent-meta" do
                    "#{category.subcategories.count} subcategories • #{time_ago_in_words(category.created_at)} ago"
                  end
                end
              end
            else
              p "No categories yet. Create your first category!"
            end
          end
        end
      end
    end

    # Additional Information Panel
    columns do
      column do
        panel "🚀 Quick Actions" do
          div class: "recent-content" do
            para do
              link_to "➕ New Post", new_admin_post_path, class: "button", style: "margin-right: 10px;"
              link_to "➕ New Category", new_admin_category_path, class: "button", style: "margin-right: 10px;"
              link_to "➕ New Subcategory", new_admin_subcategory_path, class: "button"
            end
          end
        end
      end

      column do
        panel "📊 System Info" do
          div class: "recent-content" do
            para "🔧 Rails Version: #{Rails.version}"
            para "🗄️ Database: SQLite"
            para "📅 Last Updated: #{time_ago_in_words(Post.maximum(:updated_at) || Time.current)} ago"
            para "🌟 Active Admin Version: 3.4.0"
          end
        end
      end
    end
  end
end
