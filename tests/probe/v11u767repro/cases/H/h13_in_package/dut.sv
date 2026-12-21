`define J(q) (q)
`define K(a, b) ((a) + (b))
`define W(A, B, C) w(A, B, C);
package p;
  function void w(int a, int b, int c); endfunction
  function int f(int q);
    int t;
    `W(1,
       `J(q),
       3)
    t = 1;
    return t;
  endfunction
  int z2 = 3;
endpackage
module top;
  int z1 = p::f(1);
endmodule
