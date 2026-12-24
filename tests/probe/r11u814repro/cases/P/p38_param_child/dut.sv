module sink #(parameter W = 16) (input [W-1:0] in, output [15:0] out);
  assign out = in;
endmodule

module top(input b, output [15:0] port);
  sink #(.W(8)) u({2'b10, 1'b0}, port);
endmodule
