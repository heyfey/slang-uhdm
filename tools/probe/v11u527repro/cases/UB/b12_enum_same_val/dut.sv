parameter int Z = 1;
module c;
  typedef enum { Z0, Z } e_t;
  logic [7:Z] v;
endmodule
module top; c u(); endmodule
