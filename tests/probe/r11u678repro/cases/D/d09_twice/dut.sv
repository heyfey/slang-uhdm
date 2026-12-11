interface T;
  logic x;
endinterface
interface I (T t);
  logic [7:0] d;
endinterface
module c (I i, output logic [7:0] y);
  assign y = i.d;
endmodule
module top (output logic [7:0] y, output logic [7:0] z);
  T tt ();
  I u (tt);
  c c0 (.i(u), .y(y));
  c c1 (.i(u), .y(z));
endmodule
