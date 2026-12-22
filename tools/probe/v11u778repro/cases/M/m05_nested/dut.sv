module top(output logic [7:0] o);
  typedef struct packed { logic [7:0] v; } in_t;
  typedef struct packed { logic [7:0] u; in_t n; } q_t;
  localparam q_t QP = '{u: 8'h05, n: '{v: 8'd9}};
  if (1) begin : blk
    assign o = (QP.n.v == 8'd9) ? 8'd1 : 8'd2;
  end
endmodule
