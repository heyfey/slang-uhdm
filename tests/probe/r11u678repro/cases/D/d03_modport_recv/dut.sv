interface T;
  logic x;
endinterface
interface I (T t);
  logic [7:0] d;
  modport m (input d);
endinterface
module c (I.m i, output logic [7:0] y);
  assign y = i.d;
endmodule
module top (output logic [7:0] y);
  T tt ();
  I u (tt);
  c c0 (.i(u), .y(y));
endmodule
