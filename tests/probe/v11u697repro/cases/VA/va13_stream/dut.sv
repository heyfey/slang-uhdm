module m (input logic [3:0] x, output logic [7:0] y);
  if (1) begin : gg
    wire [3:0] arr [2];
    assign arr = '{x, ~x};
    assign y = {>>{arr}};
  end
endmodule
module top (input logic [3:0] x, output logic [7:0] y);
  m u (.x(x), .y(y));
endmodule
