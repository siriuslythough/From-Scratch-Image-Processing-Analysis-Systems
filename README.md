# From-Scratch Image Processing & Analysis Systems

## Overview
This project implements a collection of **classical image processing algorithms from first principles**, with the goal of understanding image representations, structural operations, and geometric reasoning at the pixel and signal level.

All core operations were implemented **without relying on high-level image processing libraries**, emphasizing algorithmic clarity and numerical control.

## Key Components
- **Pixel-level image operations**
  - Geometric transformations (rotation, flipping, transposition)
  - Channel-wise processing and grayscale conversion
  - Binary masking and object removal

- **Information representation analysis**
  - Bit-plane decomposition of grayscale images
  - Progressive reconstruction and analysis of information loss
  - Color quantization using k-means clustering

- **Morphological and convolutional operators**
  - Set-based erosion and dilation with arbitrary structuring elements
  - Transposed convolution implemented from scratch
  - Generic handling of kernel size, stride, and origin

- **Geometric detection and segmentation**
  - Hough Transform implemented from first principles
  - Circular object detection and binary mask generation
  - Evaluation using IoU and Dice metrics

## Implementation Details
- **Language:** MATLAB  
- MATLAB was chosen to prioritize **numerical transparency and algorithmic expressiveness**, which is particularly suitable for classical signal and image processing tasks.

External libraries were used only for image input/output and visualization.

## Motivation
This project was developed to build a **strong conceptual foundation in image analysis**, focusing on:
- how image information is structured,
- how geometry and morphology emerge from pixel-level operations, and
- how classical techniques complement modern learning-based approaches.

The techniques explored here are directly applicable to **scientific and hyperspectral imaging**, where understanding signal structure and efficiency is critical.

