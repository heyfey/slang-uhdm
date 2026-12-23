localparam int P = 255;
module dut (output logic [7:0] o, output logic [7:0] q);
  localparam int L = 255;
  assign o = 8'(P) - 8'd1;
  assign q = 8'(L) - 8'd1;
endmodule
