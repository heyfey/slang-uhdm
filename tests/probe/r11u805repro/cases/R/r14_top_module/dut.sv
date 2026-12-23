module dut #(parameter real G = 3.25) (input logic [7:0] a, output logic [11:0] y);
  localparam int K = int'(G * 4.0);
  assign y = a * 4'(K);
endmodule
