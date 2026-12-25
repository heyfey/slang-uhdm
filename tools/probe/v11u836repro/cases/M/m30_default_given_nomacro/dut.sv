module sub(input logic a, input logic b = 1'b1);
endmodule
module top(input logic a);
  sub u(.a(a), .b(a));
endmodule
