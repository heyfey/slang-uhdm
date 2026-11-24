parameter int Z = 0;
module c;
  typedef enum { Z0, Z } e_t;
  logic [31:Z] v;
endmodule
module top; c u(); endmodule
