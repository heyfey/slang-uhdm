`define B bus b(.c(c));
interface bus(input logic c);
  logic d;
endinterface
module top(input logic c);
  `B
endmodule
