module m #(parameter int N = 1, parameter type T = struct packed { logic a; logic b; }) (input T [N-1:0] p, output logic o);
  assign o = ^p;
endmodule
module dut (input logic [3:0] p, input logic [5:0] q, output logic o, output logic o2);
  m #(.N(2)) u (.p(p), .o);
  m #(.N(3)) u2 (.p(q), .o(o2));
endmodule
