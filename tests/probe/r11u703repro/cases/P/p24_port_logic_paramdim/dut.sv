module m #(parameter int N = 1, parameter type T = logic [1:0]) (input T [N-1:0] p, output logic o);
  assign o = ^p;
endmodule
module dut (input logic [3:0] p, output logic o);
  m #(.N(2)) u (.p(p), .o);
endmodule
