interface T;
  logic x;
endinterface
interface I (T t1, T t2);
  logic [7:0] d;
endinterface
module c (I i, output logic [7:0] y);
  assign y = i.d;
endmodule
module top (output logic [7:0] y);
  T ta ();
  T tb ();
  I u (ta, tb);
  c c0 (.i(u), .y(y));
endmodule
