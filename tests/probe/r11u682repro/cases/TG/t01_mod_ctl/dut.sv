module top(input logic [15:0] pf, output logic [7:0] o);
  typedef logic [1:0][3:0] t;
  t a [2];
  assign a[0] = pf[7:0];
  assign o = a[0];
endmodule
