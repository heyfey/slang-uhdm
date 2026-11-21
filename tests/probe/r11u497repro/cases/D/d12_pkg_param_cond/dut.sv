package p;
  localparam int L = 4;
  function automatic int f(int x);
    int t;
    if (L > 2) t = 1;
    else t = 2;
    return t + x;
  endfunction
endpackage
module dut(output int y);
  assign y = p::f(1);
endmodule
