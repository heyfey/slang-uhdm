parameter int Z = 3;
module c;
  localparam int Y = 3;
  logic [7:Y] v;
  logic [7:Z] w;
endmodule
module top; c u(); endmodule
