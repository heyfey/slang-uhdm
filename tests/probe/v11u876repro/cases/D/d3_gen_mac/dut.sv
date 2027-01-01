`define M 5
`define Z 0
`define MF(a) a
`define H #
`define DL #5
`define E
`define CLK clk
`define EV (posedge clk)
`define N 2
`define C go
module m(input clk, input go, input a, input b, output w, output w2, output w3);
  logic x; parameter P = 3;
  for (genvar i = 0; i < 3; i++) begin : gg
    logic y;
    initial #`M y = 1;
  end
endmodule
