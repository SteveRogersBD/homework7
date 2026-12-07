import { useEffect, useState } from 'react'
import './App.css'

interface Event {
  event_id: number
  event_name: string
  event_date: string
  category_name: string
}

function App() {
  const [events, setEvents] = useState<Event[]>([])

  function loadEvents() {
    fetch('http://127.0.0.1:5000/api/events')
      .then(function (response) {
        return response.json()
      })
      .then(function (data: Event[]) {
        setEvents(data)
      })
  }

  useEffect(function () {
    loadEvents()
  }, [])

  return (
    <main className="app-shell">
      <header className="page-header">
        <p className="eyebrow">CAMPUS LIFE</p>
        <h1>Campus Event Board</h1>
        <p className="subtitle">Find something happening on campus.</p>
      </header>

      <section className="events-panel" aria-labelledby="events-heading">
        <div className="panel-heading">
          <div>
            <p className="eyebrow">WHAT'S ON</p>
            <h2 id="events-heading">Upcoming events</h2>
          </div>
          <span className="event-count">{events.length} events</span>
        </div>

        <div className="table-scroll">
          <table>
            <thead>
              <tr>
                <th scope="col">Event</th>
                <th scope="col">Date</th>
                <th scope="col">Category</th>
              </tr>
            </thead>
            <tbody>
              {events.map(function (event) {
                return (
                  <tr key={event.event_id}>
                    <td className="event-name">{event.event_name}</td>
                    <td>{event.event_date}</td>
                    <td>
                      <span className="category-tag">{event.category_name}</span>
                    </td>
                  </tr>
                )
              })}
            </tbody>
          </table>
        </div>
      </section>

      <footer>Campus Event Board</footer>
    </main>
  )
}

export default App
