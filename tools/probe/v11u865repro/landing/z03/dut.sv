module top(output logic [15:0] y, output logic [7:0] z);
  localparam logic [15:0] K = 16 'h 00_ff;
  assign y = K;
  assign z = 8 'b 1010_0101;
endmodule
