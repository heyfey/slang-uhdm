program prg (input logic [3:0] i, output logic [3:0] o);
  generate
    assign o = i;
  endgenerate
endprogram
module top (input logic [3:0] x, output logic [3:0] y);
  prg u (.i(x), .o(y));
endmodule
