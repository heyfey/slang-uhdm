module m (input logic [3:0] x, output logic b);
  for (genvar i = 0; i < 3; i++) begin : gg
    wire [3:0] arr [2];
    wire [3:0] brr [2];
    assign arr = '{x, ~x};
    assign brr = '{~x, x};
    if (i == 1) begin : k
      assign b = (arr == brr);
    end
  end
endmodule
module top (input logic [3:0] x, output logic b0, b1);
  m u0 (.x(x), .b(b0));
  m u1 (.x(~x), .b(b1));
endmodule
