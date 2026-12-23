program prg (input logic [3:0] i, output logic [3:0] o);
  for (genvar k = 0; k < 4; k++) begin : g
    assign o[k] = i[k];
  end
endprogram
module top (input logic [3:0] x, output logic [3:0] y);
  prg u (.i(x), .o(y));
endmodule
