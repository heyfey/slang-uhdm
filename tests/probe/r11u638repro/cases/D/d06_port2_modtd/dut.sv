module top #(parameter type T = logic [3:0])(input T [1:0][1:0] x, output logic o);
  assign o = x[0][0][0];
endmodule
