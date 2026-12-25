module top(input logic [15:0] t, output logic [15:0] y [3]);
  for (genvar i = 0; i < 3; i++) begin : g
    logic [3:0] x = 8'h42;
    assign y[i] = x ^ t;
  end
endmodule
