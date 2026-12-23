typedef logic [3:0] T;
module top #(parameter longint N = 2)(input T [N-1:0] x, output logic o);
  assign o = x[0][0];
endmodule
