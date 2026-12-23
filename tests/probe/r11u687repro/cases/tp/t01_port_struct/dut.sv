module top #(parameter int N = 2, parameter type T = struct packed {logic a; logic b;})
  (input T [N-1:0] i, output logic o);
  assign o = i[0].a;
endmodule
