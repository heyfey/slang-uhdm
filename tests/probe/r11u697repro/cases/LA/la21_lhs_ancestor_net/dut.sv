module top (input logic [3:0] x, output logic [3:0] y [2]);
  for (genvar g = 0; g < 2; g++) begin : gg
    wire [3:0] arr [2];
    if (1) begin : gi
      assign arr = '{x, ~x};
    end
    assign y[g] = arr[g];
  end
endmodule
