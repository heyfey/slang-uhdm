typedef logic [3:0] t_t;

module top (input logic d, output logic q);
  t_t v;
  assign v = {4{d}};
  assign q = v[0];
endmodule
