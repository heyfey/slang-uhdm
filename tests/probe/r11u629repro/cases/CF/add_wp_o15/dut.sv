module dut (output logic [15:0] o);
  localparam int unsigned W = 8;
  localparam int P = 255;
  localparam int N = -3;
  assign o = W'(5) + W'(P);
endmodule
