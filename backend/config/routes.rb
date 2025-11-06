Rails.application.routes.draw do
  # Define your application routes per the DSL in https://guides.rubyonrails.org/routing.html

  # Reveal health status on /up that returns 200 if the app boots with no exceptions, otherwise 500.
  # Can be used by load balancers and uptime monitors to verify that the app is live.
  get "up" => "rails/health#show", as: :rails_health_check

  # API routes - matching Python Django structure
  namespace :api do
    # Sales endpoints
    get 'sales/getStoreSales', to: 'sales#get_store_sales'
    get 'sales/getStoreSalesSorted', to: 'sales#get_store_sales_sorted'
    
    # Delivery endpoints
    get 'deliveries/getStoreDeliveries', to: 'deliveries#get_store_deliveries'
    get 'deliveries/getStoreDeliveriesSorted', to: 'deliveries#get_store_deliveries_sorted'
    
    # Critical Issues endpoints
    get 'criticalissues/getCriticalIssues', to: 'critical_issues#get_critical_issues'
    get 'criticalissues/getCriticalIssuesSorted', to: 'critical_issues#get_critical_issues_sorted'
    
    # POS Issues endpoints
    get 'posissues/getPosIssues', to: 'pos_issues#get_pos_issues'
    get 'posissues/getPosIssuesSorted', to: 'pos_issues#get_pos_issues_sorted'
    
    # Promotion endpoints
    get 'activepromotions/getPromotions', to: 'promotions#get_promotions'
    get 'activepromotions/getPromotionsSorted', to: 'promotions#get_promotions_sorted'
    
    # Performance endpoints
    get 'performance/getStorePerformance', to: 'performance#get_store_performance'
    get 'performance/getStorePerformanceSorted', to: 'performance#get_store_performance_sorted'
    
    # Response Time endpoints
    get 'responsetime/getResponseTimes', to: 'response_times#get_response_times'
    get 'responsetime/getResponseTimesSorted', to: 'response_times#get_response_times_sorted'
    
    # Weekly Events endpoints
    get 'weeklyevents/getWeeklyEvents', to: 'weekly_events#get_weekly_events'
    
    # Application Issue endpoints (for chat)
    post 'ApplicationIssue/getApplicationIssue', to: 'application_issues#get_application_issue'
    get 'ApplicationIssue/getAllApplicationIssues', to: 'application_issues#get_all_application_issues'
    
    # Ticket Status endpoints
    post 'TicketStatus/getTicketStatus', to: 'ticket_status#get_ticket_status'
    get 'TicketStatus/getAllTicketStatus', to: 'ticket_status#get_all_ticket_status'
    
    # Feedback endpoints
    get 'positiveFeedback/getPositiveFeedback', to: 'feedback#get_positive_feedback'
    get 'positiveFeedback/getPositiveFeedbackSorted', to: 'feedback#get_positive_feedback_sorted'
    
    # Configuration endpoints
    post 'Configuration/getConfiguration', to: 'configuration#get_configuration'
    get 'Configuration/getAllConfiguration', to: 'configuration#get_all_configuration'
    
    # Calendar endpoints
    get 'calendar/getCalendarData', to: 'calendar#get_calendar_data'
  end
end
