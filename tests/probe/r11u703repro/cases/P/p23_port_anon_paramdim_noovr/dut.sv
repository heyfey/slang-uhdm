module m #(parameter int N = 2, parameter type T = struct packed { logic a; logic b; }) (input T [N-1:0] p, output logic o);
  assign o = ^p;
endmodule
module dut (input logic [3:0] p, output logic o);
  m u (.p(p), .o);
endmodule
