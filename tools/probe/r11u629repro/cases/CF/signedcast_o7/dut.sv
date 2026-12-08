module dut (output logic [7:0] o);
  localparam int unsigned W = 8;
  localparam int P = 255;
  localparam int unsigned PU = 255;
  localparam P2 = 255;
  localparam logic [7:0] PL = 8'd255;
  localparam int N = -3;
  assign o = signed'(8'd3) - 8'd5;
endmodule
