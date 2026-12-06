program prg (input logic [3:0] i, output logic [3:0] o);
  for (genvar k = 0; k < 2; k++) begin : g
    if (k == 0) begin : a
      assign o[1:0] = i[1:0];
    end else begin : b
      assign o[3:2] = i[3:2];
    end
  end
endprogram
module top (input logic [3:0] x, output logic [3:0] y);
  prg u1 (.i(x), .o(y));
endmodule
