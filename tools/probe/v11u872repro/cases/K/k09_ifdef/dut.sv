`ifdef X
module a(input x);
endmodule
`else
module a(input y);
endmodule
`endif
module top;
  a i(.y(1'b0));
endmodule
