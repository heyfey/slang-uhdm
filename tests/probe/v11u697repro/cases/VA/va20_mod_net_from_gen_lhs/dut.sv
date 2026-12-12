module m (input logic [3:0] x, output logic [3:0] y [2]);
  wire [3:0] arr [2];
  if (1) begin : gg
    assign arr = '{x, ~x};
  end
  assign y = arr;
endmodule
module top (input logic [3:0] x, output logic [3:0] y [2]);
  m u (.x(x), .y(y));
endmodule
