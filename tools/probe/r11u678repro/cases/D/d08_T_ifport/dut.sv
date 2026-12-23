interface S;
  logic z;
endinterface
interface T (S s);
  logic x;
endinterface
interface I (T t);
  logic [7:0] d;
endinterface
module c (I i, output logic [7:0] y);
  assign y = i.d;
endmodule
module top (output logic [7:0] y);
  S ss ();
  T tt (ss);
  I u (tt);
  c c0 (.i(u), .y(y));
endmodule
