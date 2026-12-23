program prg #(parameter int N = 2) (input logic [3:0] i, output logic [3:0] o);
  for (genvar k = 0; k < N; k++) begin : g
    assign o[k] = i[k];
  end
endprogram
module top (input logic [3:0] x, output logic [3:0] y);
  prg #(.N(3)) u1 (.i(x), .o(y));
endmodule
