`define NAME sub
module `NAME (input logic clk,
              input logic en,
              output logic q);
  assign q = clk & en;
endmodule
module dut(input logic c, input logic e, output logic o);
  sub u(.clk(c), .en(e), .q(o));
endmodule
