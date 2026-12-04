module top(.y(out[0:3]), i);
  input i;
  output [0:7] out;
  assign out = {8{i}};
endmodule
