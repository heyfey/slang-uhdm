module top #(parameter type T = struct packed { logic [3:0] op; logic [7:0] a; }) (input T [3:0] x, output logic [7:0] o);
  assign o = x[0].a;
endmodule
