module sub(output [7:0] o);
  wire [3:0] w;
  assign w = 6'h2e;
  assign o = w;
endmodule
module top(output [7:0] o1, output [7:0] o2);
  sub u1(.o(o1));
  sub u2(.o(o2));
endmodule
