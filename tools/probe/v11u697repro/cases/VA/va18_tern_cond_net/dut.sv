module m (input logic s, input logic [3:0] x, output logic [3:0] y [2]);
  if (1) begin : gg
    wire [3:0] arr [2];
    logic [3:0] brr [2];
    assign arr = '{x, ~x};
    assign brr = '{~x, x};
    assign y = s ? brr : arr;
  end
endmodule
module top (input logic s, input logic [3:0] x, output logic [3:0] y [2]);
  m u (.s(s), .x(x), .y(y));
endmodule
