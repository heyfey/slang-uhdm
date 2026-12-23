module dut (input logic [2:0] x, output logic [1:0] y);
  localparam int p = 5;
  assign y = p[x +: 2];
endmodule
