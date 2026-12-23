module c(.a({b, e}));
  input b;
  input e;
endmodule
module top(input logic x, y);
  c ci(.a({x, y}));
endmodule
