module a(input x);
endmodule
module a(input y);
`define W 3
endmodule
module top;
  logic [`W:0] v;
  a i(.x(1'b0));
endmodule
