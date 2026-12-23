interface T;
  logic x;
endinterface
interface I (T t [2]);
  logic [7:0] d;
endinterface
module c (I i, output logic [7:0] y);
  assign y = i.d;
endmodule
module top (output logic [7:0] y);
  T tt [2] ();
  I u (tt);
  c c0 (.i(u), .y(y));
endmodule
