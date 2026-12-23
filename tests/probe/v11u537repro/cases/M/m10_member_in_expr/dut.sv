module top(output logic [3:0] o);
  typedef struct packed {
    logic [3:0] a;
  } s_t;
  localparam s_t P = '{a: 4'd2};
  assign o = P.a + 4'd1;
endmodule
