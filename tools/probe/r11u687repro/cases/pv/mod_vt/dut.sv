module top(input logic [1:0] i, output logic [3:0] o);
  typedef logic [1:0] e_t;
  e_t [1:0] v;
  assign v = i;
  assign o = v;
endmodule
