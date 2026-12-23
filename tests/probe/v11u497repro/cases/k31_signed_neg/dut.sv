module dut(input int a, output int y);
  function automatic int f(int x);
    byte t;
    bit [3:0] u;
    t = -1;
    u = 4'hF;
    return t + u + x;
  endfunction
  assign y = f(a);
endmodule
