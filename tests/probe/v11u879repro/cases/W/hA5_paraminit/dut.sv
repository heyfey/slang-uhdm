module top(output logic [15:0] o);
  parameter P = 8'hA5;
  localparam [63:0] RD = P;
  localparam Z = RD + 1;
endmodule
