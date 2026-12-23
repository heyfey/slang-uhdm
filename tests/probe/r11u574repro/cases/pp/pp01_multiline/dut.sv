`define ICG my_gate
module `ICG (
    input logic clk,
    input logic en,
    output logic q
);
  assign q = clk & en;
endmodule
module dut(input logic clk, en, output logic q);
  my_gate u (.clk(clk), .en(en), .q(q));
endmodule
