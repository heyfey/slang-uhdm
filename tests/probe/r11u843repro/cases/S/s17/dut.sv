module sub(output [39:0] o);
  assign o = "AB";
endmodule
module top(output [39:0] o1, output [39:0] o2);
  sub u1(.o(o1));
  sub u2(.o(o2));
endmodule
