package t;
  localparam int R = 5;
  function int f(int b);
    f = R;
  endfunction
endpackage
module dut (output int a);
  assign a = t::f(1);
endmodule
