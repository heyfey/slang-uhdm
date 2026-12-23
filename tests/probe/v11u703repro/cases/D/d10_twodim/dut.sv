module dm #(parameter int N = 1, parameter type T = struct packed { logic a; logic b; }) (input T [N-1:0][0:0] p, output logic o);
  assign o = ^p;
endmodule
module dut (input logic [3:0] d, output logic o);
  dm #(.N(2)) u (.p(d), .o);
endmodule
