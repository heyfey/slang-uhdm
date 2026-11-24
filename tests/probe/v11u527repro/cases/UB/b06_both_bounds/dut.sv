parameter int Z = 6;
module c;
  logic [Z:Z] v;
  logic [Z+1:Z] w;
endmodule
module top; c u(); endmodule
