typedef struct {
  logic x;
  logic z;
} s_t;

module top #(type T = s_t);
  T k [1:0];
endmodule
