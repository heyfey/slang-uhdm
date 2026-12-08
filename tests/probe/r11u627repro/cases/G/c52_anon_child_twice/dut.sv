module c #(parameter type T = struct packed { logic [3:0] op; logic [7:0] a; }) (output logic [7:0] o);
  T [3:0] x;
  assign x = '1;
  assign o = x[0].a;
endmodule
module top (output logic [7:0] o1, output logic [7:0] o2);
  c u1 (.o(o1));
  c u2 (.o(o2));
endmodule
