import { useEffect, useState, ReactNode } from 'react';

export function Card({
    isPrimary,
    children,
}: {
    isPrimary?: boolean;
    children?: ReactNode;
}) {
    const [rendering, setRendering] = useState('');
    const defaultRendering = 'block p-4 rounded-md border border-gray-300';

    useEffect(() => {
        setRendering(
            isPrimary
                ? `${defaultRendering} bg-lime-600 border-lime-600 text-white`
                : defaultRendering,
        );
    }, [isPrimary]);

    return <div className={rendering}>{children}</div>;
}

export default Card;
