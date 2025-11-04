import { Navigate, Route, Routes } from 'react-router-dom';
import ListQuote from './page/list-quote';
import EditQuote from './page/edit-quote';

export function App() {
    return (
        <div>
            <Routes>
                <Route path="/" element={<Navigate to="/quote" />} />
                <Route path="/quote">
                    <Route index element={<ListQuote />} />
                    <Route path="new" element={<EditQuote />} />
                    <Route path=":id" element={<EditQuote />} />
                </Route>
            </Routes>
        </div>
    );
}

export default App;
