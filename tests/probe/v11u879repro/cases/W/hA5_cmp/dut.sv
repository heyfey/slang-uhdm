module top(output logic o);
  parameter P = 8'hA5;
  localparam [63:0] RD = P;
  assign o = RD > 3;
endmodule
