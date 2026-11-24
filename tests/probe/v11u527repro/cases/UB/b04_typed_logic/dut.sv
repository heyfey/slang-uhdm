parameter logic [7:0] Z = 6;
module c;
  logic [31:Z] v;
  wire [Z:0] w;
endmodule
module top; c u(); endmodule
