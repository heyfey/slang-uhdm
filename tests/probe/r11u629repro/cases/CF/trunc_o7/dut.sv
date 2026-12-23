module dut (output logic [7:0] o);
  localparam int unsigned W = 8;
  localparam int P = 255;
  localparam int N = -3;
  assign o = 4'(8'hff) - 4'd1;
endmodule
