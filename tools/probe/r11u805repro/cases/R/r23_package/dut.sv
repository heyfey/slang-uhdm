package pk;
  parameter real G = 3.25;
  localparam int K = int'(G * 4.0);
endpackage
module dut(input logic [7:0] a, output logic [11:0] y);
  assign y = a * 4'(pk::K);
endmodule
