module sub #(parameter int W = 8, parameter type addr_t = logic [W-1:0])
  (input addr_t [1:0] d, output addr_t [1:0] q);
  addr_t [1:0] x;
  assign x = d;
  assign q = x;
endmodule
module top(input logic [7:0] d, output logic [7:0] q);
  sub #(.W(4), .addr_t(logic [3:0])) u(.d(d), .q(q));
endmodule
