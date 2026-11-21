module dut(output int y);
  function automatic int f(int x = 3);
    int t;
    t = 5;
    return t + x;
  endfunction
  assign y = f();
endmodule
