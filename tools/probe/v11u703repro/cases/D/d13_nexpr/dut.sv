module dm #(parameter int N = 1, parameter type T = struct packed { logic a; logic b; }) (input T [2*N-1:0] p, output logic o);
  assign o = ^p;
endmodule
module dut (input logic [3:0] d, output logic o);
  dm #(.N(1)) u (.p(d), .o);
endmodule
