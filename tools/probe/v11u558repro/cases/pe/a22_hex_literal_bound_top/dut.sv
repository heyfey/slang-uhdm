module top(.y(out['h3:0]), i);
  input i;
  output [7:0] out;
  assign out = {8{i}};
endmodule
