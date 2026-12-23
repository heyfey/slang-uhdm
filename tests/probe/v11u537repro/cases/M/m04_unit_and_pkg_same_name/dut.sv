package pk;
  typedef struct packed {
    logic [7:0] a;
  } s_t;
endpackage
typedef struct packed {
  logic [2:0] a;
} s_t;
module top(output logic [2:0] o);
  localparam s_t P = '{a: 3'd5};
  assign o = P.a;
endmodule
