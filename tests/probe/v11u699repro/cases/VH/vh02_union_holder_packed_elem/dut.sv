module top (input logic [3:0] d, output logic [3:0] q);
  typedef union {
    struct packed { logic [1:0] a; logic [1:0] c; } slot[2];
    logic [7:0] raw;
  } u_t;
  u_t pk;
  assign pk.slot[1].a = d[1:0];
  assign q = {2'b0, pk.slot[1].a};
endmodule
