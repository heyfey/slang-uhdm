interface prg (input logic [3:0] i, output logic [3:0] o);
  for (genvar k = 0; k < 4; k++) begin : g
    assign o[k] = i[3-k];
  end
endinterface
module top (input logic [3:0] x, output logic [3:0] y);
  prg u1 (.i(x), .o(y));
endmodule
