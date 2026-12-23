package q;
  function automatic int g (int x, int y = 3, logic [3:0] w = 4'd2); return x + y; endfunction
endpackage
package p;
  function automatic int c (int x); return q::g(x); endfunction
endpackage
module top(input int a, output int z);
  assign z = a;
endmodule
