package t;
  localparam int R = 'h5;
  function int f();
    f = R;
  endfunction
endpackage
module dut (output int a);
  assign a = t::f();
endmodule
