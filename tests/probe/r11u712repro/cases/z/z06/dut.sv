package t;
  localparam int R = 5;
  function int f();
    int x;
    x = R;
    f = x;
  endfunction
endpackage
module dut (output int a);
  assign a = t::f();
endmodule
