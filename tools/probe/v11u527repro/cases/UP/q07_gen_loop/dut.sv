localparam int K = 2;
module b(input logic [7:0] x); endmodule
module top;
  for (genvar i = 0; i < 2; i++) begin : g
    b u(.x(K + i));
  end
endmodule
