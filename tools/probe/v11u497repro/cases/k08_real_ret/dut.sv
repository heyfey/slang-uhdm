module dut(output int y);
  function automatic real f(int x);
    real r;
    int t;
    t = 4;
    r = 1.5;
    return r;
  endfunction
  localparam real R = f(2);
  assign y = int'(R);
endmodule
