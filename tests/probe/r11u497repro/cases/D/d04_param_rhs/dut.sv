module dut #(parameter int P = 1)(output int y);
  function automatic int f(int x);
    int t, u;
    t = P;
    u = 3;
    return t + u + x;
  endfunction
  assign y = f(1);
endmodule
