module dut(input logic [15:0] v, output int y);
  localparam int W [2] = '{4, 8};
  assign y = $bits(v[W[1]-1:0]);
endmodule
