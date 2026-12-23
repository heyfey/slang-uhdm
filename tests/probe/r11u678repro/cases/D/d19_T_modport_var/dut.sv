interface T;
  logic x;
  logic [3:0] w;
  modport mp (input x, output w);
endinterface
interface I (T t);
  logic [7:0] d;
endinterface
module c (I i, output logic [7:0] y);
  assign y = i.d;
endmodule
module top (output logic [7:0] y);
  T tt ();
  I u (tt);
  c c0 (.i(u), .y(y));
endmodule
