module dut(output int y);
  function automatic int f(int x);
    int t, u;
    t = 5;
    t += 1;
    u = t;
    return u;
  endfunction
  assign y = f(3);
endmodule
