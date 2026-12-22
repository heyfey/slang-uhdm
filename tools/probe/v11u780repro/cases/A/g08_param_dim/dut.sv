package pk;
  typedef logic [2:0] v_t;
endpackage
module leafm #(parameter type arr_t = pk::v_t [1:0], parameter int N = 2) (input logic [11:0] i, output logic [11:0] q);
  arr_t [N-1:0] m;
  assign m = i;
  assign q = m;
endmodule
module top(input logic [11:0] i, output logic [11:0] q);
  leafm k (.i(i), .q(q));
endmodule
