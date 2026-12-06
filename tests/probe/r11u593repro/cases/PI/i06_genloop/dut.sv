program prg (input logic [3:0] i, output logic [3:0] o);
  assign o = i;
endprogram
module top (input logic [3:0] x, output logic [3:0] y [2]);
  for (genvar k = 0; k < 2; k++) begin : g
    prg u (.i(x), .o(y[k]));
  end
endmodule
