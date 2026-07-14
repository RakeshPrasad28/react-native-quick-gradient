package com.rnquickgradient

import com.facebook.react.bridge.ReadableArray
import com.facebook.react.module.annotations.ReactModule
import com.facebook.react.uimanager.SimpleViewManager
import com.facebook.react.uimanager.ThemedReactContext
import com.facebook.react.uimanager.ViewManagerDelegate
import com.facebook.react.uimanager.annotations.ReactProp
import com.facebook.react.viewmanagers.RNQuickGradientViewManagerDelegate
import com.facebook.react.viewmanagers.RNQuickGradientViewManagerInterface

@ReactModule(name = RNQuickGradientViewManager.NAME)
class RNQuickGradientViewManager :
    SimpleViewManager<RNQuickGradientView>(),
    RNQuickGradientViewManagerInterface<RNQuickGradientView> {

    companion object {
        const val NAME = "RNQuickGradientView"
    }

    private val delegate = RNQuickGradientViewManagerDelegate(this)

    override fun getDelegate(): ViewManagerDelegate<RNQuickGradientView> = delegate

    override fun getName(): String = NAME

    override fun createViewInstance(reactContext: ThemedReactContext): RNQuickGradientView {
        return RNQuickGradientView(reactContext)
    }

    @ReactProp(name = "colors")
    override fun setColors(view: RNQuickGradientView, colors: ReadableArray?) {
        if (colors == null) return
        val colorArray = IntArray(colors.size())
        for (i in 0 until colors.size()) {
            colorArray[i] = colors.getInt(i)
        }
        view.setColors(colorArray)
    }

    @ReactProp(name = "locations")
    override fun setLocations(view: RNQuickGradientView, locations: ReadableArray?) {
        if (locations == null) {
            view.setLocations(null)
            return
        }
        val locArray = FloatArray(locations.size())
        for (i in 0 until locations.size()) {
            locArray[i] = locations.getDouble(i).toFloat()
        }
        view.setLocations(locArray)
    }

    @ReactProp(name = "startX", defaultFloat = 0.5f)
    override fun setStartX(view: RNQuickGradientView, value: Float) {
        view.setStartX(value)
    }

    @ReactProp(name = "startY", defaultFloat = 0f)
    override fun setStartY(view: RNQuickGradientView, value: Float) {
        view.setStartY(value)
    }

    @ReactProp(name = "endX", defaultFloat = 0.5f)
    override fun setEndX(view: RNQuickGradientView, value: Float) {
        view.setEndX(value)
    }

    @ReactProp(name = "endY", defaultFloat = 1f)
    override fun setEndY(view: RNQuickGradientView, value: Float) {
        view.setEndY(value)
    }

    @ReactProp(name = "useAngle", defaultBoolean = false)
    override fun setUseAngle(view: RNQuickGradientView, value: Boolean) {
        view.setUseAngle(value)
    }

    @ReactProp(name = "angle", defaultFloat = 0f)
    override fun setAngle(view: RNQuickGradientView, value: Float) {
        view.setAngle(value)
    }

    @ReactProp(name = "angleCenterX", defaultFloat = 0.5f)
    override fun setAngleCenterX(view: RNQuickGradientView, value: Float) {
        view.setAngleCenterX(value)
    }

    @ReactProp(name = "angleCenterY", defaultFloat = 0.5f)
    override fun setAngleCenterY(view: RNQuickGradientView, value: Float) {
        view.setAngleCenterY(value)
    }
}
