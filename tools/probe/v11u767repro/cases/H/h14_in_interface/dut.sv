`define J(q) (q)
`define K(a, b) ((a) + (b))
`define W(A, B, C) w(A, B, C);
interface ifc;
  function void w(int a, int b, int c); endfunction
  int q, t;
  initial begin
    `W(1,
       `J(q),
       3)
    t = 1;
  end
  int z3;
endinterface
module top;
  ifc i();
endmodule
