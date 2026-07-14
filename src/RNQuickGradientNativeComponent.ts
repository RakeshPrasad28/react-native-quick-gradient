import type { HostComponent, ViewProps } from 'react-native';
import type { Float, Int32 } from 'react-native/Libraries/Types/CodegenTypes';
import codegenNativeComponent from 'react-native/Libraries/Utilities/codegenNativeComponent';

export interface NativeProps extends ViewProps {
    colors: ReadonlyArray<Int32>;
    locations?: ReadonlyArray<Float>;
    startX?: Float;
    startY?: Float;
    endX?: Float;
    endY?: Float;
    useAngle?: boolean;
    angle?: Float;
    angleCenterX?: Float;
    angleCenterY?: Float;
}

export default codegenNativeComponent<NativeProps>(
    'RNQuickGradientView'
) as HostComponent<NativeProps>;
