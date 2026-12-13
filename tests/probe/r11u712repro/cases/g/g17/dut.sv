package t;
  localparam int R = 5;
  function int f();
    f = R + 1;
  endfunction
endpackage
module dut (output int a);
  assign a = t::f();
endmodule
