interface T;
  logic x;
endinterface
interface I #(parameter int W = 4) (T t);
  logic [W-1:0] d;
endinterface
module c (T t, I i, output logic [7:0] y);
  assign y = i.d;
endmodule
module top (output logic [7:0] y);
  T tt ();
  I #(.W(8)) u (tt);
  c c0 (.t(tt), .i(u), .y(y));
endmodule
