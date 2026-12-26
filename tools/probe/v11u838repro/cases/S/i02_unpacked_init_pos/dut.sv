module top;
  typedef struct {
    logic x;
    logic z;
  } s_t;
  s_t k [1:0] = '{'{1'b0, 1'b1}, '{1'b1, 1'b0}};
endmodule
