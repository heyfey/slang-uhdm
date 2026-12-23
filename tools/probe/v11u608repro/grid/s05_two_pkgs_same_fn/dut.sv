package p1;
  function automatic int f(int x); return x + 1; endfunction
endpackage
package p2;
  function automatic int f(int x); return x + 2; endfunction
endpackage
module top (output int o);
  assign o = p1::f(1) + p2::f(1);
endmodule
