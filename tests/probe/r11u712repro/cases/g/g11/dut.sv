package t;
  localparam int R = 5;
  function int f(int b);
    if (b > 0) return R;
    return 0;
  endfunction
endpackage
module dut (output int a);
  assign a = t::f(1);
endmodule
