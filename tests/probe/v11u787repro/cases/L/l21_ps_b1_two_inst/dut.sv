module sub;
  logic [15:0] PSEL;
  assign PSEL[15:1] = 'b1;
endmodule
module hdl_top;
  sub u1();
  sub u2();
endmodule
