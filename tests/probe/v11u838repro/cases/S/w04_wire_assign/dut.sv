typedef struct {
  logic x;
  logic z;
} s_t;
module top(input logic a);
  wire s_t k [1:0];
  assign k[0].x = a;
endmodule
