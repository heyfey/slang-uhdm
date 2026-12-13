package t;
  localparam int R = 5;
  function int f(); f = R; endfunction
endpackage
module dut (output int a);
  assign a[7:0] = t::f();
endmodule
