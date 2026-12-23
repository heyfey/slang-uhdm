interface ifc;
  logic [15:0] PSEL;
endinterface
module hdl_top;
  ifc u();
  assign u.PSEL = 'b1;
endmodule
