module hdl_top;
  struct packed { logic [7:0] a; logic [7:0] b; } PSEL;
  assign PSEL.a = 'b1;
endmodule
