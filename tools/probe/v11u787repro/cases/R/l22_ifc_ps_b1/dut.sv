interface ifc;
  logic [15:0] PSEL;
  assign PSEL[15:1] = 'b1;
endinterface
module hdl_top;
  ifc u();
endmodule
