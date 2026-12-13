package t;
  localparam int R = 5;
  function int f();
    f = R;
  endfunction
endpackage
module m (output int a);
  assign a = t::f();
endmodule
module dut (output int a, output int b, output int c);
  m u1 (.a(a));
  m u2 (.a(b));
  m u3 (.a(c));
endmodule
