module sub(.y(out[0:0]), i);
  input i;
  output [7:0] out;
  assign out = {8{i}};
endmodule
module top(input logic i, output logic y);
  sub u(.y(y), .i(i));
endmodule
