interface ifc(input logic clk);
  logic v;
  logic w;
  generate
    always @(posedge clk) v <= ~v;
  endgenerate
endinterface
module top(input logic clk, input logic en, input logic d, output logic q, output logic y);
  ifc u(.clk(clk));
  generate
    always_latch if (en) q <= d;
  endgenerate
  assign y = u.v;
endmodule
