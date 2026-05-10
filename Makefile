.PHONY: all clean install proto

GO := go
GOBIN := $(shell $(GO) env GOPATH)/bin
PROTO_SRC := proto
OUT_DIR := pb
THIRD_PARTY := ../third_party

proto: install
	@mkdir -p $(OUT_DIR)
	PATH=$(GOBIN):$$PATH protoc --proto_path=$(PROTO_SRC) \
		--proto_path=$(THIRD_PARTY) \
		--go_out=paths=source_relative:$(OUT_DIR) \
		--go-grpc_out=paths=source_relative:$(OUT_DIR) \
		--grpc-gateway_out=paths=source_relative:$(OUT_DIR) \
		$(PROTO_SRC)/common.proto \
		$(PROTO_SRC)/candles.proto \
		$(PROTO_SRC)/heatmap.proto
	@if [ ! -f $(OUT_DIR)/go.mod ]; then \
		cd $(OUT_DIR) && $(GO) mod init github.com/jonhdark1024/clearning-map-api-def/pb; \
		echo "replace google.golang.org/genproto => google.golang.org/genproto v0.0.0-20240930140551-af27646dc61f" >> go.mod; \
	fi
	cd $(OUT_DIR) && $(GO) mod tidy

clean:
	rm -rf $(OUT_DIR)/*

all: proto