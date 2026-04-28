#include "image_processor.h"
#include <stdlib.h>
#include <string.h>

#define STB_IMAGE_IMPLEMENTATION
#include "stb_image.h"

#define STB_IMAGE_WRITE_IMPLEMENTATION
#include "stb_image_write.h"

#define STB_IMAGE_RESIZE_IMPLEMENTATION
#include "stb_image_resize2.h"

extern "C" {

ImageData resize_image(const uint8_t* input_data, int32_t width, int32_t height, int32_t channels, int32_t new_width, int32_t new_height) {
    uint8_t* output_data = (uint8_t*)malloc(new_width * new_height * channels);
    if (!output_data) return {NULL, 0, 0, 0};

    stbir_resize_uint8_linear(input_data, width, height, 0, output_data, new_width, new_height, 0, (stbir_pixel_layout)channels);

    return {output_data, new_width, new_height, channels};
}

ImageData rotate_image(const uint8_t* input_data, int32_t width, int32_t height, int32_t channels, int32_t degrees) {
    // Simplified rotation for 90, 180, 270 degrees
    int32_t new_width = width;
    int32_t new_height = height;
    
    if (degrees == 90 || degrees == 270) {
        new_width = height;
        new_height = width;
    }

    uint8_t* output_data = (uint8_t*)malloc(new_width * new_height * channels);
    if (!output_data) return {NULL, 0, 0, 0};

    for (int y = 0; y < height; ++y) {
        for (int x = 0; x < width; ++x) {
            int32_t nx, ny;
            if (degrees == 90) {
                nx = (height - 1) - y;
                ny = x;
            } else if (degrees == 180) {
                nx = (width - 1) - x;
                ny = (height - 1) - y;
            } else if (degrees == 270) {
                nx = y;
                ny = (width - 1) - x;
            } else {
                nx = x;
                ny = y;
            }

            for (int c = 0; c < channels; ++c) {
                output_data[(ny * new_width + nx) * channels + c] = input_data[(y * width + x) * channels + c];
            }
        }
    }

    return {output_data, new_width, new_height, channels};
}

ImageData grayscale_image(const uint8_t* input_data, int32_t width, int32_t height, int32_t channels) {
    // Always returns a single channel grayscale image
    uint8_t* output_data = (uint8_t*)malloc(width * height);
    if (!output_data) return {NULL, 0, 0, 0};

    for (int i = 0; i < width * height; ++i) {
        uint32_t r = input_data[i * channels + 0];
        uint32_t g = (channels >= 2) ? input_data[i * channels + 1] : r;
        uint32_t b = (channels >= 3) ? input_data[i * channels + 2] : r;
        
        // Typical grayscale conversion: 0.299R + 0.587G + 0.114B
        output_data[i] = (uint8_t)(0.299f * r + 0.587f * g + 0.114f * b);
    }

    return {output_data, width, height, 1};
}

int32_t save_image(const char* file_path, const uint8_t* data, int32_t width, int32_t height, int32_t channels, ImageFormat format) {
    switch (format) {
        case IMAGE_FORMAT_PNG:
            return stbi_write_png(file_path, width, height, channels, data, width * channels);
        case IMAGE_FORMAT_JPEG:
            return stbi_write_jpg(file_path, width, height, channels, data, 90);
        case IMAGE_FORMAT_BMP:
            return stbi_write_bmp(file_path, width, height, channels, data);
        case IMAGE_FORMAT_WEBP:
            // WebP writing not supported by stb_image_write. 
            // In a real project, you would use libwebp here.
            return 0; 
        default:
            return 0;
    }
}

void free_image_data(uint8_t* data) {
    if (data) free(data);
}

}
