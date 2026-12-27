SRC_DIR := src
BUILD_DIR := build

SRCS := $(wildcard $(SRC_DIR)/*.md)
PDFS := $(patsubst $(SRC_DIR)/%.md,$(BUILD_DIR)/%.pdf,$(SRCS))

build: $(PDFS)

$(BUILD_DIR)/%.pdf: $(SRC_DIR)/%.md $(SRC_DIR)/metadata.yaml
	mkdir -p $(BUILD_DIR)
	pandoc $< \
		--pdf-engine=lualatex \
		--columns=10 \
		--metadata-file=$(SRC_DIR)/metadata.yaml \
		--resource-path=$(SRC_DIR)/ \
		-o $@

clean:
	rm -rf $(BUILD_DIR)/

.PHONY: build clean
