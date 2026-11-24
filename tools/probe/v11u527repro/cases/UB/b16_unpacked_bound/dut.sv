parameter int Z = 3;
module c;
  logic [7:0] v [Z:0];
  logic [Z:0] w [1:0];
endmodule
module top; c u(); endmodule
