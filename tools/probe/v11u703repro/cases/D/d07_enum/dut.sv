module dm #(parameter int N = 1, parameter type T = enum logic [1:0] {EA, EB}) (input T [N-1:0] p, output logic o);
  assign o = ^p;
endmodule
module dut (input logic [3:0] d, output logic o);
  dm #(.N(2)) u (.p(d), .o);
endmodule
