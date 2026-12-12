module m (input logic [3:0] x, output logic [3:0] y [2]);
  typedef logic [3:0] a_t [2];
  if (1) begin : gg
    wire [3:0] arr [2];
    assign arr = '{x, ~x};
    assign y = a_t'(arr);
  end
endmodule
module top (input logic [3:0] x, output logic [3:0] y [2]);
  m u (.x(x), .y(y));
endmodule
