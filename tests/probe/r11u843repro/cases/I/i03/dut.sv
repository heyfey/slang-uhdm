module sub(output [7:0] o);
  wire [3:0] w;
  assign w = 6'h2e;
  assign o = w;
endmodule
module top(output [7:0] o);
  sub u(.o(o));
endmodule
