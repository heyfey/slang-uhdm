interface T;
  logic x;
endinterface
interface I (T t);
  logic [7:0] d;
endinterface
module c (I i, output logic [7:0] y);
  assign y = i.d;
endmodule
module top (output logic [7:0] y);
  T tt ();
  I u [2] (tt);
  c c0 (.i(u[0]), .y(y));
endmodule
