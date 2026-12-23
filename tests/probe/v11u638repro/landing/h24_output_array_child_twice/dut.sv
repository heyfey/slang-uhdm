typedef logic [3:0] T;
module child #(parameter int N = 2)(input logic i, output T [N-1:0] y);
  assign y = {N{{4{i}}}};
endmodule
module top(input logic i, output T [1:0] a, output T [2:0] b);
  child u0(.i(i), .y(a));
  child #(.N(3)) u1(.i(i), .y(b));
endmodule
