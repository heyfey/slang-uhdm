parameter int Z = 6;
module c #(parameter int Z = 6) ();
  logic [31:Z] v;
endmodule
module top; c u(); endmodule
