"use client"

import { motion } from "framer-motion"
import { useTheme } from "./ThemeProvider"

export default function AnimatedBackground() {
  return (
    <div className="fixed inset-0 overflow-hidden pointer-events-none bg-blue-50">
      {/* Simple solid blue accent spot for subtle effect */}
      <motion.div
        className="absolute rounded-full blur-2xl bg-blue-200"
        style={{
          width: 320,
          height: 320,
          left: '60%',
          top: '20%',
        }}
        animate={{
          scale: [1, 1.1, 1],
          opacity: [0.25, 0.35, 0.25],
        }}
        transition={{
          duration: 8,
          repeat: Number.POSITIVE_INFINITY,
          ease: "easeInOut",
        }}
      />
    </div>
  )
}
