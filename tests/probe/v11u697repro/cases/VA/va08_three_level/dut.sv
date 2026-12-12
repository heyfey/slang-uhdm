module m (input logic [3:0] x, output logic [3:0] y [2][2]);
  for (genvar i = 0; i < 2; i++) begin : a
    wire [3:0] arr [2];
    assign arr = '{x, ~x};
    if (i >= 0) begin : b
      for (genvar j = 0; j < 2; j++) begin : c
        wire [3:0] crr [2];
        assign crr = arr;
        assign y[i][j] = crr[j];
      end
    end
  end
endmodule
module top (input logic [3:0] x, output logic [3:0] y [2][2]);
  m u (.x(x), .y(y));
endmodule
