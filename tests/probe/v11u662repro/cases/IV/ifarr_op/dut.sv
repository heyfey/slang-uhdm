interface I; logic q; endinterface
module mi (I i, input logic a);
  assign i.q = a;
endmodule
module top (input logic [1:0] a, b);
  I ii[1:0] ();
  mi u[1:0] (ii, a[1:0] & b[1:0]);
endmodule
