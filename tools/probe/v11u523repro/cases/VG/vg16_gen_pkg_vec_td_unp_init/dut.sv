package p; typedef logic [7:0] by_t; endpackage
module top(input logic clk, input logic [7:0] d, output logic [15:0] o);
  for (genvar i = 0; i < 1; i++) begin : g
    p::by_t [1:0] be = '0;
    always_ff @(posedge clk) be[0] <= d;
    assign o = be;
  end
endmodule
