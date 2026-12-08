module dut (output logic [7:0] o);
  localparam int unsigned W = 8;
  localparam int P = 255;
  localparam int N = -3;
  assign o = 40'(5) - 40'd7;
endmodule
