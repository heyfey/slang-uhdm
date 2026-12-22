module top(input logic [7:0] a, output logic [7:0] o);
  typedef struct packed { logic [7:0] u; logic [7:0] v; } q_t;
  localparam q_t QP = '{u: 8'h05, v: 8'd9};
  if (1) begin : blk
    assign o = ($bits(QP.v) == 8) ? a : 8'd2;
  end
endmodule
