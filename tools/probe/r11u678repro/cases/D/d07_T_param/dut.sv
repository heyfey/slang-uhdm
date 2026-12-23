interface T #(parameter int N = 2);
  logic [N-1:0] x;
endinterface
interface I (T t);
  logic [7:0] d;
endinterface
module c (I i, output logic [7:0] y);
  assign y = i.d;
endmodule
module top (output logic [7:0] y);
  T #(.N(5)) tt ();
  I u (tt);
  c c0 (.i(u), .y(y));
endmodule
