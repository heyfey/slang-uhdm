module top(output [7:0] y);
  struct packed { logic [3:0] a, b; } s;
  assign s.a[1] = 6/2;
  assign y = s;
endmodule
