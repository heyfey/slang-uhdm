module top();
  struct packed signed { logic [2:0] a; bit b; } v;
  logic [3:0] w;
  assign w = v;
endmodule
