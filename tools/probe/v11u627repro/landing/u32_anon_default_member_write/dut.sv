module top #(parameter type T = struct packed { logic [3:0] op; logic [7:0] a; }) (output logic o);
  T [3:0] x;
  assign x[1].a = 8'h5;
  assign o = x[1].a[0];
endmodule
