module m(input a, output y);
  wire a;
  assign y = a;
endmodule
module top(input i, output o);
  m u(.*, .a(i), .y(o));
endmodule
