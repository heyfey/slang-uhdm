module dut(output int y);
  function automatic int f(int x);
    int t;
    t = 5;
    return t + x;
  endfunction
  localparam int P = f(3);
  assign y = P;
endmodule
