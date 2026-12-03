module top;
  typedef struct { int a, b; } S;
  for (genvar i = 0; i < 2; i++) begin : g
    S s = '{2{i}};
  end
endmodule
