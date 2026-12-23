typedef logic [3:0] T;
module top #(parameter type TP = logic [1:0])(input T [$bits(TP)-1:0] x, output logic o);
  assign o = x[0][0];
endmodule
