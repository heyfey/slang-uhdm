typedef struct {
  logic x;
  logic z;
} s_t;
module sub(input s_t k [1:0]);
endmodule
module top;
  s_t w [1:0];
  sub u(.k(w));
endmodule
