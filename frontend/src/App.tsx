import React from 'react'
import CalendarView from './components/CalendarView'
import NotificationBell from './components/NotificationBell'

export default function App(){
  return (
    <div style={{maxWidth: 1200, margin: '0 auto', padding: 16}}>
      <header style={{display:'flex', justifyContent:'space-between', alignItems:'center'}}>
        <h1>AI-CAR-MANAGER — CRMS_TJ</h1>
        <NotificationBell />
      </header>
      <hr/>
      <CalendarView />
      <p style={{marginTop: 24}}>
        이 화면은 데모 스텁입니다. API 주소는 VITE_API_URL 환경변수로 설정하세요.
      </p>
    </div>
  )
}
