module m #(parameter int N = 1, parameter type T = struct packed { logic a; logic b; }) (input T [N-1:0] p, output logic o);
  assign o = ^p;
endmodule
module dut (input logic [3:0] p, output logic o);
  m #(.N(2), .T(logic [1:0])) u (.p(p), .o);
endmodule
