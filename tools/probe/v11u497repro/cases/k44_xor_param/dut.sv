module dut(output int y);
  function automatic int f(int x);
    int t;
    t = 5;
    return t + x;
  endfunction
  localparam int Q = f(1) ^ 3;
  assign y = Q;
endmodule
