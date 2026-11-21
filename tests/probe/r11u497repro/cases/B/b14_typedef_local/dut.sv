module dut(input int a, output int y);
  typedef logic [7:0] byte_t;
  function automatic int f(int x);
    byte_t t;
    t = 8'h12;
    return t + x;
  endfunction
  assign y = f(a);
endmodule
