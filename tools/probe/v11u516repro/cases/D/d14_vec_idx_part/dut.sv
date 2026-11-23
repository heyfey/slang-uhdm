module dut(input logic [2:0] i, output int y);
  logic [15:0] v;
  assign y = $bits(v[i+:4]);
endmodule
