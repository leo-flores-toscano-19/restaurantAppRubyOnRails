import { Injectable } from '@angular/core';
import { HttpClient, HttpParams } from '@angular/common/http';
import { Observable } from 'rxjs';

@Injectable({
  providedIn: 'root'
})
export class ApiService {
  private baseUrl = '/api'; // Proxy will forward to http://localhost:3010

  constructor(private http: HttpClient) {}

  // Sales endpoints
  getStoreSales(): Observable<any> {
    return this.http.get(`${this.baseUrl}/sales/getStoreSales`);
  }

  getStoreSalesSorted(sortBy: string, sortDirection: string): Observable<any> {
    const params = new HttpParams()
      .set('sortBy', sortBy)
      .set('sortDirection', sortDirection);
    return this.http.get(`${this.baseUrl}/sales/getStoreSalesSorted`, { params });
  }

  // Delivery endpoints
  getStoreDeliveries(): Observable<any> {
    return this.http.get(`${this.baseUrl}/deliveries/getStoreDeliveries`);
  }

  getStoreDeliveriesSorted(sortBy: string, sortDirection: string): Observable<any> {
    const params = new HttpParams()
      .set('sortBy', sortBy)
      .set('sortDirection', sortDirection);
    return this.http.get(`${this.baseUrl}/deliveries/getStoreDeliveriesSorted`, { params });
  }

  // Critical Issues endpoints
  getCriticalIssues(): Observable<any> {
    return this.http.get(`${this.baseUrl}/criticalissues/getCriticalIssues`);
  }

  getCriticalIssuesSorted(sortBy: string, sortDirection: string): Observable<any> {
    const params = new HttpParams()
      .set('sortBy', sortBy)
      .set('sortDirection', sortDirection);
    return this.http.get(`${this.baseUrl}/criticalissues/getCriticalIssuesSorted`, { params });
  }

  // POS Issues endpoints
  getPosIssues(): Observable<any> {
    return this.http.get(`${this.baseUrl}/posissues/getPosIssues`);
  }

  getPosIssuesSorted(sortBy: string, sortDirection: string): Observable<any> {
    const params = new HttpParams()
      .set('sortBy', sortBy)
      .set('sortDirection', sortDirection);
    return this.http.get(`${this.baseUrl}/posissues/getPosIssuesSorted`, { params });
  }

  // Promotion endpoints
  getPromotions(): Observable<any> {
    return this.http.get(`${this.baseUrl}/activepromotions/getPromotions`);
  }

  getPromotionsSorted(sortBy: string, sortDirection: string): Observable<any> {
    const params = new HttpParams()
      .set('sortBy', sortBy)
      .set('sortDirection', sortDirection);
    return this.http.get(`${this.baseUrl}/activepromotions/getPromotionsSorted`, { params });
  }

  // Performance endpoints
  getStorePerformance(): Observable<any> {
    return this.http.get(`${this.baseUrl}/performance/getStorePerformance`);
  }

  getStorePerformanceSorted(sortBy: string, sortDirection: string): Observable<any> {
    const params = new HttpParams()
      .set('sortBy', sortBy)
      .set('sortDirection', sortDirection);
    return this.http.get(`${this.baseUrl}/performance/getStorePerformanceSorted`, { params });
  }

  // Response Time endpoints
  getResponseTimes(): Observable<any> {
    return this.http.get(`${this.baseUrl}/responsetime/getResponseTimes`);
  }

  getResponseTimesSorted(sortBy: string, sortDirection: string): Observable<any> {
    const params = new HttpParams()
      .set('sortBy', sortBy)
      .set('sortDirection', sortDirection);
    return this.http.get(`${this.baseUrl}/responsetime/getResponseTimesSorted`, { params });
  }

  // Weekly Events endpoints
  getWeeklyEvents(): Observable<any> {
    return this.http.get(`${this.baseUrl}/weeklyevents/getWeeklyEvents`);
  }

  // Application Issue endpoints (for chat)
  getApplicationIssue(): Observable<any> {
    return this.http.post(`${this.baseUrl}/ApplicationIssue/getApplicationIssue`, {});
  }

  getAllApplicationIssues(): Observable<any> {
    return this.http.get(`${this.baseUrl}/ApplicationIssue/getAllApplicationIssues`);
  }

  // Ticket Status endpoints
  getTicketStatus(): Observable<any> {
    return this.http.post(`${this.baseUrl}/TicketStatus/getTicketStatus`, {});
  }

  getAllTicketStatus(): Observable<any> {
    return this.http.get(`${this.baseUrl}/TicketStatus/getAllTicketStatus`);
  }

  // Feedback endpoints
  getPositiveFeedback(): Observable<any> {
    return this.http.get(`${this.baseUrl}/positiveFeedback/getPositiveFeedback`);
  }

  getPositiveFeedbackSorted(sortBy: string, sortDirection: string): Observable<any> {
    const params = new HttpParams()
      .set('sortBy', sortBy)
      .set('sortDirection', sortDirection);
    return this.http.get(`${this.baseUrl}/positiveFeedback/getPositiveFeedbackSorted`, { params });
  }

  // Configuration endpoints
  getConfiguration(): Observable<any> {
    return this.http.post(`${this.baseUrl}/Configuration/getConfiguration`, {});
  }

  getAllConfiguration(): Observable<any> {
    return this.http.get(`${this.baseUrl}/Configuration/getAllConfiguration`);
  }

  // Calendar endpoints
  getCalendarData(): Observable<any> {
    return this.http.get(`${this.baseUrl}/calendar/getCalendarData`);
  }
}

