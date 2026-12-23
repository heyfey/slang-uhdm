module ma(input int a, output int y);
  `include "f.svh"
  assign y = f(a);
endmodule
module mb(input int a, output int y);
  `include "f.svh"
  always_comb y = f(a);
endmodule
module dut(input int a, output int y1, output int y2);
  ma ia(.a(a), .y(y1));
  mb ib(.a(a), .y(y2));
endmodule
