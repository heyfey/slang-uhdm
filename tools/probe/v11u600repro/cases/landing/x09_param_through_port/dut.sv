interface bus #(parameter int W = 4)(input logic clk);
  logic [W-1:0] d;
  modport m(input clk, output d);
  modport s(input clk, input d);
endinterface
module subw(bus.s p, output logic [7:0] q);
  localparam int L = p.W;
  assign q = 8'(L);
endmodule
module top(input logic clk);
  logic [7:0] q1, q2;
  bus #(.W(6)) i1(.clk(clk));
  bus #(.W(8)) i2(.clk(clk));
  subw u1(.p(i1), .q(q1));
  subw u2(.p(i2), .q(q2));
endmodule
