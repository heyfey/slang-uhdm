module top (input logic [3:0] x, output logic [3:0] y);
  if (1) begin : gg
    logic [3:0] arr [2];
    assign arr = '{x, ~x};
    assign y = arr[1];
  end
endmodule
