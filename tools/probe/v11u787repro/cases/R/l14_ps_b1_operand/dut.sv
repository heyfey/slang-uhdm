module hdl_top;
  logic [15:0] PSEL;
  assign PSEL[15:1] = ~'b1;
endmodule
