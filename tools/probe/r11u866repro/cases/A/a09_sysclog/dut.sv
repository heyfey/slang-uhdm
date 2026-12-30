// abstains: a call but `$signed` / `$unsigned`
module top(input logic a);
  foo u1(.x($clog2(4)));
endmodule
