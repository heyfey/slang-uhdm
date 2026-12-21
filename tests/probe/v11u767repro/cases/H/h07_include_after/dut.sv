`define J(q) (q)
`define K(a, b) ((a) + (b))
`define W(A, B, C) w(A, B, C);
module top;
  function void w(int a, int b, int c); endfunction
  int q, t;
  initial begin
    `W(1,
       `J(q),
       3)
`include "h07.svh"
    t = 1;
    q = 2;
  end
  int z1;
  assign z1 = q;
endmodule
