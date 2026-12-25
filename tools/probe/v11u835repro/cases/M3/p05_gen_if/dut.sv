module top(input logic [15:0] t, output logic [15:0] y);
  if (1) begin : g
    logic [3:0] x = 8'h42;
    assign y = x ^ t;
  end
endmodule
