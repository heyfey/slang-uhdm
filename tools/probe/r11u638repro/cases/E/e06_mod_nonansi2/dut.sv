module top(x, o);
  typedef logic [3:0] T;
  input T [1:0][1:0] x;
  output logic o;
  assign o = x[0][0][0];
endmodule
