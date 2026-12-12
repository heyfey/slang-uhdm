module top #(parameter type T = logic [1:0])
  (input logic [3:0] i, output logic o);
  T [1:0] v;
  assign v = i;
  assign o = v[0][0];
endmodule
