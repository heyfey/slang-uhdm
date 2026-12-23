module top(output logic [1:0] o);
  typedef struct packed {
    logic [1:0] y;
  } in_t;
  typedef struct packed {
    in_t x;
    logic z;
  } s_t;
  localparam s_t P = '{x: '{y: 2'd3}, z: 1'b0};
  assign o = P.x.y;
endmodule
