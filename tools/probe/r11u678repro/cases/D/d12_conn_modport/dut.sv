interface T;
  logic x;
  modport mp (input x);
endinterface
interface I (T t);
  logic [7:0] d;
endinterface
module c (I i, output logic [7:0] y);
  assign y = i.d;
endmodule
module top (output logic [7:0] y);
  T tt ();
  I u (tt.mp);
  c c0 (.i(u), .y(y));
endmodule
