`define TD typedef logic [3:0] z_t;

typedef logic [3:0] z_t;
typedef logic [1:0] a_t;

module t (output z_t w, output a_t v);
  assign w = 4'd1;
  assign v = 2'd1;
endmodule
