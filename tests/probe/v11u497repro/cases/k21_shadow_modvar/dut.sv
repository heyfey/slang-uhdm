module dut(input int a, output int y);
  logic [3:0] t;
  assign t = 4'h3;
  function automatic int f(int x);
    byte t;
    t = 5;
    return t + x;
  endfunction
  assign y = f(a);
endmodule
