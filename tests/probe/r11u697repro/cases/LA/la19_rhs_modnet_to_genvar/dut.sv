module top (input logic [3:0] x, output logic [3:0] y [2]);
  wire [3:0] arr [2];
  assign arr = '{x, ~x};
  for (genvar g = 0; g < 2; g++) begin : gg
    logic [3:0] v [2];
    assign v = arr;
    assign y[g] = v[g];
  end
endmodule
