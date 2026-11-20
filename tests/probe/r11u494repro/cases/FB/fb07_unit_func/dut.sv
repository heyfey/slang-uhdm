function automatic int uf(int x);
  int t;
  logic [3:0] q [$];
  t = x;
  return t;
endfunction
module dut(input int a, output int y);
  assign y = uf(a);
endmodule
