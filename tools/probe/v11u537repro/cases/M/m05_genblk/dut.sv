module top(output logic [3:0] o);
  typedef struct packed {
    logic [3:0] a;
  } s_t;
  if (1) begin : g
    localparam s_t P = '{a: 4'd7};
    assign o = P.a;
  end
endmodule
