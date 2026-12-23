package pk; localparam logic [7:0] Q = 8'h5; parameter logic [7:0] P = Q; parameter logic [7:0] R = 8'(4'h3); endpackage
interface ifc import pk::*; (input logic [7:0] a);
  logic o;
  always_comb begin case (a) R: o = 1; default: o = 0; endcase end
endinterface
module dut(input logic clk, input logic [7:0] a, output logic o);
  ifc i(.a(a)); assign o = i.o;
endmodule
