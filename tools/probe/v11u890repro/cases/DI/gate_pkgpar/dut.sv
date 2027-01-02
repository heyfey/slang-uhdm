package p; parameter D = 2; endpackage
module top(input a, output b);
  buf #(p::D) g (b, a);
endmodule
