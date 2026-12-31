module a(input x);
endmodule
`celldefine
module a(input y);
endmodule
`endcelldefine
module top;
  a i(.x(1'b0));
endmodule
