function automatic int f(input int x);
  return x + $bits(logic [3:0]);
endfunction
module dut (input int a, output int b);
  assign b = f(a);
endmodule
