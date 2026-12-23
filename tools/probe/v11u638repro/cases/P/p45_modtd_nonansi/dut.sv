module top(x, o);
  parameter int N = 2;
  typedef logic [3:0] T;
  input T [N-1:0] x;
  output logic o;
  assign o = x[0][0];
endmodule
