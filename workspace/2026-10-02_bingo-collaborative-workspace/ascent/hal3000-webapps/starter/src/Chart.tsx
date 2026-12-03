import { useEffect, useRef } from 'react'
import * as echarts from 'echarts/core'
import { LineChart } from 'echarts/charts'
import { GridComponent, LegendComponent, TooltipComponent } from 'echarts/components'
import { CanvasRenderer } from 'echarts/renderers'

// Only the ECharts parts the app uses; add more here (BarChart, ScatterChart, ...).
echarts.use([LineChart, GridComponent, LegendComponent, TooltipComponent, CanvasRenderer])

export function Chart({ option, className }: { option: echarts.EChartsCoreOption; className?: string }) {
  const el = useRef<HTMLDivElement>(null)
  useEffect(() => {
    const chart = echarts.init(el.current!)
    const resize = () => chart.resize()
    window.addEventListener('resize', resize)
    return () => {
      window.removeEventListener('resize', resize)
      chart.dispose()
    }
  }, [])
  useEffect(() => {
    echarts.getInstanceByDom(el.current!)?.setOption(option, true)
  }, [option])
  return <div ref={el} className={className} />
}
