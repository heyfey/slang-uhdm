package q;
  localparam int P = 5;
endpackage
package t;
  function int f();
    f = q::P;
  endfunction
endpackage
module m (output int a);
  assign a = t::f();
endmodule
module dut (output int a, output int b);
  m u1 (.a(a));
  m u2 (.a(b));
endmodule
