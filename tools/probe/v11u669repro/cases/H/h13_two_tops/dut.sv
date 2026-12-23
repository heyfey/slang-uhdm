module top_a (input logic x, output logic y); assign y = ~x; endmodule
module top_b (input logic [1:0] x, output logic y);
  sub s (.x(x[0]), .y(y));
endmodule
module sub (input logic x, output logic y); assign y = x; endmodule
