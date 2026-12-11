module top(output logic [63:0] o, output logic [15:0] p, output logic [15:0] q);
  parameter [1:0][3:0][7:0] P3 = 64'h0102030405060708;
  parameter [0:1][7:0] PA = 16'hA5C3;
  localparam [1:0][7:0] LP = 16'h1234;
  assign o = P3;
  assign p = PA;
  assign q = LP;
endmodule
