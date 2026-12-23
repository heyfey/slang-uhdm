module sub #(parameter K = 1) (.y(out[K]), i);
  input i;
  output [3:0] out;
  assign out = {4{i}};
endmodule
module top(input logic i, output logic y);
  sub #(.K(2)) u(.y(y), .i(i));
endmodule
