module top(output logic [7:0] o);
  localparam logic [15:0] WD = 16'h1234, Q = 16'h00ff;
  assign o = WD[7:0] ^ Q[7:0];
endmodule
