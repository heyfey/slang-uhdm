package p;
  typedef logic [3:0] my_t;
endpackage
module m(input p::my_t a, output [3:0] y);
  wire [3:0] a;
  assign y = a;
endmodule
