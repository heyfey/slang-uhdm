program prg (input logic [3:0] i, output logic [3:0] o);
  assign o = i;
endprogram
module top #(parameter A = 1) (input logic [3:0] x, output logic [3:0] y, z);
  if (A == 1) begin : ga
    prg u (.i(x), .o(y));
  end else begin : gb
    prg u (.i(x), .o(y));
  end
  if (A != 1) begin : gc
    prg u (.i(x), .o(z));
  end else begin : gd
    prg u (.i(x), .o(z));
  end
endmodule
