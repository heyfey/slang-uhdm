module dut(input logic [7:0] a, output int y);
  function automatic int f(input int m);
    int t = '1;
    return t ^ m;
  endfunction
  assign y = f(3);
endmodule
