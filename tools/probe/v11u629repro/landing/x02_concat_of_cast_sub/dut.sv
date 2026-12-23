module dut (output logic [8:0] o);
  localparam int P = 255;
  assign o = {8'(P) - 8'd1, 1'b0};
endmodule
