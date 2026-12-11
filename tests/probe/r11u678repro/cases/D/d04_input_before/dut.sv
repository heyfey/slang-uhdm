interface T;
  logic x;
endinterface
interface I (input logic clk, T t);
  logic [7:0] d;
endinterface
module c (I i, output logic [7:0] y);
  assign y = i.d;
endmodule
module top (input logic clk, output logic [7:0] y);
  T tt ();
  I u (clk, tt);
  c c0 (.i(u), .y(y));
endmodule
