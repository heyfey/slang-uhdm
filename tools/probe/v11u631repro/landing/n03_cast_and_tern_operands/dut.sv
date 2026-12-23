module dut (output logic [7:0] o);
  localparam real Q = 1.5;
  localparam int P = 255;
  assign o = (8'(P) - 8'd1) + (Q ? 8'd1 : 8'd2);
endmodule
