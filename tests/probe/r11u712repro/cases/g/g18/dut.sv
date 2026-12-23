package t;
  localparam int R = 5;
  function int f(int b);
    f = b;
    f = R;
  endfunction
endpackage
module dut (output int a);
  assign a = t::f(2);
endmodule
