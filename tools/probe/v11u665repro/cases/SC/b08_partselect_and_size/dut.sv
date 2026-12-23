module dut (input logic [7:0] x, output logic [3:0] o, output int s);
  logic [7:0] a [4];
  logic d [$size(a):0];
  logic e [$bits(a):0];
  assign o = x[$high(a):0];
  assign s = $dimensions(a) + $size(d) + $size(e);
endmodule
