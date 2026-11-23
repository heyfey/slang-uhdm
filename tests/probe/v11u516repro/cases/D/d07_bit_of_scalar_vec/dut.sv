module dut(output int y);
  logic [15:0] v;
  assign y = $bits(v[3]);
endmodule
