module top #(parameter type T = logic [7:0]) (output logic [7:0] o);
  T [3:0] x;
  assign x = '0;
  assign o = x[0];
endmodule
