// a conditional over nets and a literal
module top(input logic a, input logic c);
  foo u1(.x(a ? c : 1'b0));
endmodule
