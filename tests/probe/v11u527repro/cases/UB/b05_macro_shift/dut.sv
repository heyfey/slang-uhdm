`define XL 32
parameter int unsigned Z = 6;
module c;
  logic [`XL-1:Z] v;
endmodule
module top; c u(); endmodule
