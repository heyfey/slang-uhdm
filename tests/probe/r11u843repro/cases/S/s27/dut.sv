module top(output [31:0] o);
  logic [8*256-1:0] a;
  assign a = "a string literal of some length, forty-odd characters";
  assign o = a[31:0];
endmodule
