module dut (output logic [7:0] o);
  localparam int unsigned W = 8;
  localparam int P = 255;
  localparam int unsigned PU = 255;
  localparam P2 = 255;
  localparam logic [7:0] PL = 8'd255;
  localparam int N = -3;
  assign o = 8'(4'(20)) - 8'd1;
endmodule
