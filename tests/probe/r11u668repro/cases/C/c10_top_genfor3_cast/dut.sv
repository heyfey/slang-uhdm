module top #(parameter int N = 4) (input logic [1:0] i, output logic [N-1:0] o [3]);
  for (genvar k = 0; k < 3; k++) begin : g
    assign o[k] = (N)'(1'b1 << i);
  end
endmodule
