module top #(parameter int N = 2, parameter type T = struct packed {logic a; logic b;})
  (input logic [3:0] i, output logic o);
  T [N-1:0] v;
  assign v = i;
  assign o = v[0].a;
endmodule
