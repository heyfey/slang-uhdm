module top(.y(out[0+:4]), i);
  input i;
  output [7:0] out;
  assign out = {8{i}};
endmodule
