interface T #(parameter type DT = logic [3:0], parameter W = 'h4);
  DT x;
endinterface
interface I (T t);
  logic [7:0] d;
endinterface
module c (I i, output logic [7:0] y);
  assign y = i.d;
endmodule
module top (output logic [7:0] y);
  T #(.DT(logic [7:0])) tt ();
  I u (tt);
  c c0 (.i(u), .y(y));
endmodule
