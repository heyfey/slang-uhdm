module child(output logic [1:0] o);
  typedef struct packed {
    logic [1:0] a;
  } s_t;
  localparam s_t P = '{a: 2'd2};
  assign o = P.a;
endmodule
module top(output logic [1:0] o1, output logic [1:0] o2);
  child u1(.o(o1));
  child u2(.o(o2));
endmodule
