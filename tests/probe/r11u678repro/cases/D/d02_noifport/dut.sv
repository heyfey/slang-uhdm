interface T;
  logic x;
endinterface
interface I ();
  logic [7:0] d;
endinterface
module c (I i, output logic [7:0] y);
  assign y = i.d;
endmodule
module top (output logic [7:0] y);
  T tt ();
  I u ();
  c c0 (.i(u), .y(y));
endmodule
