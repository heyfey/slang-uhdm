package pk; localparam logic [7:0] Q = 8'h5; parameter logic [7:0] P = Q; parameter logic [7:0] R = 8'(4'h3); endpackage
module dut import pk::*; (input logic clk, input logic [7:0] a, output logic o, output logic o2);
  always_comb begin case ({a, a}) {P, R}: o = 1; default: o = 0; endcase end assign o2 = 0;
endmodule
