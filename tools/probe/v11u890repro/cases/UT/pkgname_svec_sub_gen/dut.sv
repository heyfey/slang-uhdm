package p;
typedef logic signed [3:0] w_t;
endpackage
import p::w_t;
module sub(input w_t x, output y);
  assign y = x[0];
endmodule
module top(input [3:0] a, output [2:0] b);
  for (genvar k = 0; k < 3; k++) begin : g
    sub u(.x(a), .y(b[k]));
  end
endmodule
