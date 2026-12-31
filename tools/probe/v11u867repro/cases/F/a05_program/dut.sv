program prg;
  parameter [15:0] P = "ab";
  logic [15:0] w = P;
endprogram
module top;
  prg p();
endmodule
