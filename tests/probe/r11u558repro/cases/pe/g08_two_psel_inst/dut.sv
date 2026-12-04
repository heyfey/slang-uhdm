module sub(.y(out[3:0]), .z(out[7:4]), i);
  input i;
  output [7:0] out;
  assign out = {8{i}};
endmodule
module top(input logic i, output logic [3:0] y, z);
  sub u(.y(y), .z(z), .i(i));
endmodule
