program prg ();
  wire [3:0] w;
  assign w = 4'd5;
endprogram
module top;
  prg u ();
endmodule
