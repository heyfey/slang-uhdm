package t;
  localparam int R = 5;
  function int f();
    return R;
  endfunction
endpackage
module dut (output int a);
  assign a = t::f();
endmodule
