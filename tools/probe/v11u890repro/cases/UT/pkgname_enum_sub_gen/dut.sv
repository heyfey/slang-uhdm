package p;
typedef enum logic [1:0] {A0, A1} w_t;
endpackage
import p::w_t;
module sub(input w_t x, output y);
  assign y = x;
endmodule
module top(input [3:0] a, output [2:0] b);
  for (genvar k = 0; k < 3; k++) begin : g
    sub u(.x(a), .y(b[k]));
  end
endmodule
