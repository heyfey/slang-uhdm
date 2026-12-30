// `$signed` over a net
module top(input logic [3:0] v);
  foo u1(.x($signed(v)));
endmodule
