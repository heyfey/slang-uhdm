interface T;
  logic x;
endinterface
interface I (T t);
  logic [7:0] d;
endinterface
module c (I i, I j, output logic [7:0] y);
  assign y = i.d ^ j.d;
endmodule
module top (output logic [7:0] y);
  T tt ();
  I u (tt);
  I v (tt);
  c c0 (.i(u), .j(v), .y(y));
endmodule
