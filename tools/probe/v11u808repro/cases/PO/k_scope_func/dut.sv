package b;
  function automatic int f(int x);
    return x + a::A;
  endfunction
  parameter int B = 2;
endpackage
package a;
  parameter int A = 1;
endpackage
module top(output int o);
  assign o = b::f(b::B);
endmodule
