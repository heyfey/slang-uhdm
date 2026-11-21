program prg(input int a, output int y);
  function automatic int f(int x);
    int t;
    t = 5;
    return t + x;
  endfunction
  assign y = f(a);
endprogram
module dut(input int a, output int y);
  prg p(.a(a), .y(y));
endmodule
