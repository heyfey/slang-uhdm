module top(output logic [3:0] q);
  typedef struct packed {
    logic [3:0] b;
    logic c;
  } s_t;
  localparam s_t P = '{4'h3, 1'b1};
  assign q = P.b;
endmodule
