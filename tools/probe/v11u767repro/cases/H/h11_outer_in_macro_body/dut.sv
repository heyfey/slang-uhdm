`define J(q) (q)
`define K(a, b) ((a) + (b))
`define W(A, B, C) w(A, B, C);
`define M2(x) \
    `W(1, \
       `J(x), \
       3)
module top;
  function void w(int a, int b, int c); endfunction
  int q, t;
  initial begin
    `M2(q)
    t = 1;
    q = 2;
  end
  int z1;
  assign z1 = q;
endmodule
