module top #(parameter N = 2) (input logic [7:0] a, output logic [7:0] y);
  localparam logic [-1:-N] P = '1;
  if (N == 2) begin : g
    localparam logic [-1:-N] Q = '1;
    assign y = a + P + Q;
  end
endmodule
