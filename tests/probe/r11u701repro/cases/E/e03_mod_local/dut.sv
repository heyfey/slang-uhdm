module top(input logic [3:0] a, output logic [3:0] y);
  typedef logic [3:0] T;
  T t [2];
  assign t[0] = a;
  assign y = t[0];
endmodule
