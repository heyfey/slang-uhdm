module top(output logic [7:0] o);
  parameter P = 8'hA5;
  localparam [63:0] RD = P;
  assign o = RD;
endmodule
