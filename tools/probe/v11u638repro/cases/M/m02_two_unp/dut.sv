typedef logic [3:0] T;
module top(input T [1:0][1:0] x [2], output logic o);
  assign o = x[0][0][0][0];
endmodule
