typedef struct {
  logic x;
  logic z;
} s_t;

module sub #(type T = s_t);
  T k [1:0];
endmodule

module top;
  sub #(.T(s_t)) u();
endmodule
