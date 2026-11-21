module dut(output int y);
  function automatic int f(int x);
    int t;
    t = 1;
    if (x > 10) t = 2;
    else t = 3;
    return t;
  endfunction
  assign y = f(3);
endmodule
