package pk;
  typedef struct packed {
    logic [1:0] a;
  } s_t;
  localparam s_t P = '{a: 2'd1};
endpackage
module top(output logic [1:0] o);
  assign o = pk::P.a;
endmodule
