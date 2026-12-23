module dut (output logic [7:0] o, output logic [7:0] q);
  localparam [3:0] G = 9;
  localparam int P = 255;
  assign o = {G, 4'd6};
  assign q = 8'(P) - 8'd1;
endmodule
