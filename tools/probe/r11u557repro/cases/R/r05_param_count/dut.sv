// § repStructPatRebuild557 abstains: the count is a parameter
module top;
  localparam N = 2;
  struct { int a, b; } s = '{N{4}};
endmodule
