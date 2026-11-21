module dut(output int y);
  function automatic int f(int x);
    int t;
    t = x;
    t >>>= 1;
    return t;
  endfunction
  assign y = f(8);
endmodule
