module top #(parameter type T = struct packed { logic [3:0] op; logic [7:0] a; }) (output logic [7:0] o);
  T [3:0] x;
  assign x = '0;
  assign o = x[0].a;
endmodule
