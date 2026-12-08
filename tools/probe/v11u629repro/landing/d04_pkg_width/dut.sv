package pk; localparam int P = 255; localparam int unsigned W8 = 8; endpackage
module dut  (output logic [7:0] o);
  localparam int L = 255;
  assign o = pk::W8'(L) - 8'd1;
endmodule
