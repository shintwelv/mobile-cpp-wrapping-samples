#ifndef IMAGE_PROCESSOR_H
#define IMAGE_PROCESSOR_H

#ifdef __cplusplus
extern "C" {
#endif

#include <stdint.h>

typedef enum {
    IMAGE_FORMAT_PNG = 0,
    IMAGE_FORMAT_JPEG = 1,
    IMAGE_FORMAT_BMP = 2,
    IMAGE_FORMAT_WEBP = 3
} ImageFormat;

typedef struct {
    uint8_t* data;
    int32_t width;
    int32_t height;
    int32_t channels;
} ImageData;

/**
 * Resize image to new dimensions.
 * Returns a new ImageData structure. The caller is responsible for calling free_image_data.
 */
ImageData resize_image(const uint8_t* input_data, int32_t width, int32_t height, int32_t channels, int32_t new_width, int32_t new_height);

/**
 * Rotate image by degrees (supports 90, 180, 270).
 * Returns a new ImageData structure.
 */
ImageData rotate_image(const uint8_t* input_data, int32_t width, int32_t height, int32_t channels, int32_t degrees);

/**
 * Convert image to grayscale.
 * Returns a new ImageData structure.
 */
ImageData grayscale_image(const uint8_t* input_data, int32_t width, int32_t height, int32_t channels);

/**
 * Save image data to a file in specified format.
 * Returns 1 on success, 0 on failure.
 */
int32_t save_image(const char* file_path, const uint8_t* data, int32_t width, int32_t height, int32_t channels, ImageFormat format);

/**
 * Free the memory allocated for ImageData.
 */
void free_image_data(uint8_t* data);

#ifdef __cplusplus
}
#endif

#endif // IMAGE_PROCESSOR_H
