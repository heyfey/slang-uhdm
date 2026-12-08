package pk; localparam logic [7:0] Q = 8'h5; parameter logic [7:0] P = Q; parameter logic [7:0] R = 8'(4'h3); endpackage
module dut import pk::*; (input logic clk, input logic [7:0] a, output logic [1:0] o);
  for (genvar i = 0; i < 2; i++) begin : g
    always_comb begin case (a) R: o[i] = 1; default: o[i] = 0; endcase end
  end
endmodule
