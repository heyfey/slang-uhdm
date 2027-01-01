module top(output logic [7:0] o, output logic [63:0] o2);
  parameter P = 8'hA5;
  localparam [63:0] RD = P;
  assign o = RD;
  assign o2 = RD;
endmodule
