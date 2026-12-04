module top(.y(out[4'd3:0]), i);
  input i;
  output [7:0] out;
  assign out = {8{i}};
endmodule
