module top (input logic [3:0] x, output logic [3:0] y);
  program prg (input logic [3:0] i, output logic [3:0] o);
    assign o = i;
  endprogram
  prg u (.i(x), .o(y));
endmodule
