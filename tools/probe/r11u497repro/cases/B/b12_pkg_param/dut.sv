package p;
  function automatic int f(int x);
    int t;
    t = 5;
    return t + x;
  endfunction
  localparam int Q = f(2);
endpackage
module dut(output int y);
  assign y = p::Q;
endmodule
