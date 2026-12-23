module dut(input logic [3:0] v, input logic [1:0] i, input logic a, j, output wire y);
  bufif1 g(y, a, v[i & j]);
endmodule
