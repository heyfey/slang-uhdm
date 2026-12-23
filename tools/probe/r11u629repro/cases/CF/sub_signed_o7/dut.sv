module dut (output logic [7:0] o);
  localparam int unsigned W = 8;
  localparam int P = 255;
  localparam int N = -3;
  assign o = 8'(signed'(4'hf)) - 8'd1;
endmodule
