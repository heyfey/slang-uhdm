module m (input logic [3:0] x, output logic [3:0] y [2]);
  if (1) begin : gg
    var logic [3:0] arr [2];
    assign arr = '{x, ~x};
    assign y = arr;
  end
endmodule
module top (input logic [3:0] x, output logic [3:0] y [2]);
  m u (.x(x), .y(y));
endmodule
