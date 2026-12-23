module dm #(parameter int N = 1, parameter type T = struct packed { logic a; logic b; }) (input logic [3:0] p, output logic o);
  T [N-1:0] v;
  assign v = p;
  assign o = ^v;
endmodule
module dut (input logic [3:0] d, output logic o);
  dm #(.N(2)) u (.p(d), .o);
endmodule
