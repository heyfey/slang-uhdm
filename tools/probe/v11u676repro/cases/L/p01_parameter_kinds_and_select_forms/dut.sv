package pk;
  localparam [10:0] R = 11'b10110011101;
endpackage
module top (output logic [3:0] o [8], output logic b);
  parameter [10:0] r = 11'b10110011101;
  localparam [0:10] ra = 11'b10110011101;
  localparam int ri = 32'h1234_5678;
  localparam signed [7:0] rs = -8'sd3;
  localparam int HI = 7, LO = 4;
  localparam [1:0][3:0] m = 8'hA5;
  assign o[0] = r[7:4];
  assign o[1] = ra[2:5];
  assign o[2] = ri[19:16];
  assign o[3] = rs[7:4];
  assign o[4] = r[HI:LO];
  assign o[5] = m[1];
  assign o[6] = pk::R[7 -: 4];
  assign o[7] = m[1][2:0];
  assign b = r[3];
endmodule
