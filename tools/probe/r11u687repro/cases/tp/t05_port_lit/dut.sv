module top #(parameter type T = struct packed {logic a; logic b;})
  (input T [1:0] i, output logic o);
  assign o = i[0].a;
endmodule
