module dut (output logic [7:0] o, output logic [7:0] q);
  localparam real Q = 1.5;
  localparam int P = 255;
  assign o = 8'(P) - 8'd1;
  assign q = Q ? 8'd1 : 8'd2;
endmodule
