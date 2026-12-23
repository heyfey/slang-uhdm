program prg (input logic [3:0] i, output logic [3:0] o);
  assign o = i;
endprogram
module t1 (input logic [3:0] x, output logic [3:0] y);
  prg u (.i(x), .o(y));
endmodule
module t2 (input logic [3:0] x, output logic [3:0] y);
  prg u (.i(x), .o(y));
endmodule
