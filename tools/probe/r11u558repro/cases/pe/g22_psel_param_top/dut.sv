module top #(parameter W = 4) (.y(out[W-1:0]), i);
  input i;
  output [7:0] out;
  assign out = {8{i}};
endmodule
