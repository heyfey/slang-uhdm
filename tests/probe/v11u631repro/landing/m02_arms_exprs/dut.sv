module dut (input logic [7:0] a, input logic [7:0] b, input logic i, output logic [7:0] o);
  localparam real Q = 1.5;
  assign o = Q ? a + b : a - b;
endmodule
