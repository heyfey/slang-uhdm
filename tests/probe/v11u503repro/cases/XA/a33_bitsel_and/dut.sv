module top(output logic o);
  localparam logic [15:0] WD = 16'h1234;
  assign o = WD[2] & WD[4];
endmodule
