import React from 'react';
import {
    processColor,
    type ProcessedColorValue,
    type StyleProp,
    type ViewStyle,
    type ViewProps,
} from 'react-native';
import NativeLinearGradient from './RNQuickGradientNativeComponent';

export interface Point {
    x: number;
    y: number;
}

export interface LinearGradientProps extends ViewProps {
    /**
     * An array of at least two color values that represent gradient colors.
     * Example: `['red', 'blue']` or `['#4c669f', '#3b5998', '#192f6a']`
     */
    colors: (string | number)[];

    /**
     * An optional array of numbers defining the location of each gradient color stop.
     * Each value maps to the color at the same index in the `colors` array.
     * Values must be in ascending order, between 0 and 1.
     * Example: `[0, 0.5, 1]`
     */
    locations?: number[];

    /**
     * Starting point of the gradient. Coordinates as a fraction (0-1) of the view size.
     * `{ x: 0, y: 0 }` is the top-left corner.
     * Default: `{ x: 0.5, y: 0 }`
     */
    start?: Point;

    /**
     * Ending point of the gradient. Coordinates as a fraction (0-1) of the view size.
     * `{ x: 1, y: 1 }` is the bottom-right corner.
     * Default: `{ x: 0.5, y: 1 }`
     */
    end?: Point;

    /**
     * When `true`, the gradient direction is computed from `angle` and `angleCenter`
     * instead of `start` and `end`.
     */
    useAngle?: boolean;

    /**
     * The angle of the gradient in degrees (0 = up, 90 = right, etc.).
     * Only used when `useAngle` is `true`.
     */
    angle?: number;

    /**
     * The center point for the angle calculation, as a fraction (0-1) of the view size.
     * Default: `{ x: 0.5, y: 0.5 }`
     */
    angleCenter?: Point;

    /** Style applied to the gradient view */
    style?: StyleProp<ViewStyle>;

    /** Children rendered on top of the gradient */
    children?: React.ReactNode;
}

const LinearGradient: React.FC<LinearGradientProps> = ({
    colors,
    locations,
    start,
    end,
    useAngle = false,
    angle = 0,
    angleCenter,
    style,
    children,
    ...rest
}) => {
    // Process color strings into native int32 format
    const processedColors = colors.map((color) => {
        const processed = processColor(color);
        if (processed == null) {
            // fallback to transparent if color is invalid
            return 0;
        }
        return processed as number;
    });

    return (
        <NativeLinearGradient
            {...rest}
            style={style}
            colors={processedColors}
            locations={locations}
            startX={start?.x ?? 0.5}
            startY={start?.y ?? 0}
            endX={end?.x ?? 0.5}
            endY={end?.y ?? 1}
            useAngle={useAngle}
            angle={angle}
            angleCenterX={angleCenter?.x ?? 0.5}
            angleCenterY={angleCenter?.y ?? 0.5}
        />
    );
};

export default LinearGradient;
