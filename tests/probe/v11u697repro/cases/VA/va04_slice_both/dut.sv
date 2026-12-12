module m (input logic [3:0] x, output logic [3:0] y [4]);
  if (1) begin : gg
    wire [3:0] arr [4];
    wire [3:0] brr [4];
    assign arr = '{x, ~x, x, ~x};
    assign brr[0:1] = arr[2:3];
    assign brr[2:3] = arr[0:1];
    assign y = brr;
  end
endmodule
module top (input logic [3:0] x, output logic [3:0] y [4]);
  m u (.x(x), .y(y));
endmodule
