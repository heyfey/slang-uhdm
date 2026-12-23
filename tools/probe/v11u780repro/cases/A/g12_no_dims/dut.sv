package pk;
  typedef logic [2:0] v_t;
endpackage
module leafm #(parameter type arr_t = pk::v_t [1:0]) (input logic [11:0] i, output logic [11:0] q);
  arr_t m;
  assign m = i[5:0];
  assign q = {6'b0, m};
endmodule
module top(input logic [11:0] i, output logic [11:0] q);
  leafm k (.i(i), .q(q));
endmodule
