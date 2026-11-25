module child(output logic [3:0] q);
  typedef struct packed {
    logic [3:0] b;
    logic c;
  } s_t;
  localparam s_t P = '{b: 4'h9, c: 1'b0};
  assign q = P.b;
endmodule
module top(output logic [3:0] q);
  child u(.q(q));
endmodule
