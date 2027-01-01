// landing 882 z01: actuals of a module no file defines: selects whose index or bounds read parameters
module dut (input [15:0] d, input [3:0] s, output [15:0] q);
  parameter P = 3;
  localparam HI = 7, LO = 4;
  nodef u0 (.a(d[P]), .b(d[HI:LO]), .c(d[P+1]), .e(d[P +: 4]), .f(d[HI -: 2]), .q(q[0]));
  nodef u1 (d[P], d[HI:LO], d[P-1], d[s], d[s +: 2], q[1]);
  nodef u2 (.a(d[P*2]), .b(d[HI+LO:LO]), .c(d[15 - P]), .e(d[1]), .f(d), .q(q[2]));
endmodule
