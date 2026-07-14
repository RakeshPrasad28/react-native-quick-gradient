package com.rnquickgradient

import android.content.Context
import android.graphics.Canvas
import android.graphics.LinearGradient
import android.graphics.Paint
import android.graphics.Shader
import com.facebook.react.views.view.ReactViewGroup
import kotlin.math.cos
import kotlin.math.sin

class RNQuickGradientView(context: Context) : ReactViewGroup(context) {

    init {
        setWillNotDraw(false) // Required for ViewGroups to trigger onDraw
    }

    private val paint = Paint(Paint.ANTI_ALIAS_FLAG)
    private var colors: IntArray = intArrayOf()
    private var locations: FloatArray? = null
    private var startX: Float = 0.5f
    private var startY: Float = 0f
    private var endX: Float = 0.5f
    private var endY: Float = 1f
    private var useAngle: Boolean = false
    private var angle: Float = 0f
    private var angleCenterX: Float = 0.5f
    private var angleCenterY: Float = 0.5f

    fun setColors(colors: IntArray) {
        this.colors = colors
        updateShader()
    }

    fun setLocations(locations: FloatArray?) {
        this.locations = locations
        updateShader()
    }

    fun setStartX(value: Float) {
        this.startX = value
        updateShader()
    }

    fun setStartY(value: Float) {
        this.startY = value
        updateShader()
    }

    fun setEndX(value: Float) {
        this.endX = value
        updateShader()
    }

    fun setEndY(value: Float) {
        this.endY = value
        updateShader()
    }

    fun setUseAngle(value: Boolean) {
        this.useAngle = value
        updateShader()
    }

    fun setAngle(value: Float) {
        this.angle = value
        updateShader()
    }

    fun setAngleCenterX(value: Float) {
        this.angleCenterX = value
        updateShader()
    }

    fun setAngleCenterY(value: Float) {
        this.angleCenterY = value
        updateShader()
    }

    override fun onSizeChanged(w: Int, h: Int, oldw: Int, oldh: Int) {
        super.onSizeChanged(w, h, oldw, oldh)
        updateShader()
    }

    private fun updateShader() {
        if (colors.size < 2 || width == 0 || height == 0) {
            invalidate()
            return
        }

        val w = width.toFloat()
        val h = height.toFloat()

        val x0: Float
        val y0: Float
        val x1: Float
        val y1: Float

        if (useAngle) {
            val angleRad = Math.toRadians(angle.toDouble() - 90.0)
            val dx = cos(angleRad).toFloat()
            val dy = sin(angleRad).toFloat()

            x0 = (angleCenterX - dx * 0.5f) * w
            y0 = (angleCenterY - dy * 0.5f) * h
            x1 = (angleCenterX + dx * 0.5f) * w
            y1 = (angleCenterY + dy * 0.5f) * h
        } else {
            x0 = startX * w
            y0 = startY * h
            x1 = endX * w
            y1 = endY * h
        }

        // Ensure positions aren't identical to avoid shader crash
        val finalX1 = if (x0 == x1 && y0 == y1) x1 + 0.001f else x1
        val finalY1 = if (x0 == finalX1 && y0 == y1) y1 + 0.001f else y1

        paint.shader = LinearGradient(
            x0, y0, finalX1, finalY1,
            colors,
            locations,
            Shader.TileMode.CLAMP
        )
        invalidate()
    }

    override fun onDraw(canvas: Canvas) {
        super.onDraw(canvas)
        if (colors.size >= 2) {
            canvas.drawPaint(paint)
        }
    }
}
