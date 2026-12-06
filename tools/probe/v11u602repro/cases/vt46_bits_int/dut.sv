module top(output logic o);
  localparam bit [$bits(int)-30:0] P = 3'b101;
  assign o = P[0];
endmodule
