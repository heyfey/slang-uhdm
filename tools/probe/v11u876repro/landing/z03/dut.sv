// landing 876 z03: gate terminals written as unary operations
module top (input a, input b, input c, input [3:0] v, output y, output z, output w, output x);
  and  g1 (y, ~a, !b);
  not  g2 (z, -c);
  nand g3 (w, &v, a);
  or   g4 (x, (~a), ~(b));
endmodule
