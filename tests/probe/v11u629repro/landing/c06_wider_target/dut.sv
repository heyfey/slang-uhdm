module dut (output logic [15:0] o);
  localparam int unsigned W = 8;
  localparam int P = 255;
  localparam int N = -3;
  assign o = 8'(P) - 8'd1;
endmodule
