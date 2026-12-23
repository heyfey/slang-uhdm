module c (input logic [3:0] x, output logic [3:0] y [2]);
  for (genvar i = 0; i < 1; i++) begin : gg
    wire [3:0] arr [2];
    assign arr = '{x, ~x};
    assign y = arr;
  end
endmodule
module top (input logic [3:0] x, output logic [3:0] y [3][2]);
  for (genvar k = 0; k < 3; k++) begin : gi
    c u (.x(x), .y(y[k]));
  end
endmodule
