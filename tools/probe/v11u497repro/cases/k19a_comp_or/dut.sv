module dut(output int y);
  function automatic int f(int x);
    int t;
    t = x;
    t |= 4;
    return t;
  endfunction
  assign y = f(1);
endmodule
