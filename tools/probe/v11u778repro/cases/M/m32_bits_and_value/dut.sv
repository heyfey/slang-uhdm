module top(output logic [7:0] o);
  typedef struct packed { logic [7:0] u; logic [7:0] v; } q_t;
  localparam q_t QP = '{u: 8'h05, v: 8'd9};
  if (1) begin : blk
    assign o = (QP.v == 8'd9) ? 8'd1 : 8'd2;
  end
  if (1) begin : bb
    assign o2 = ($bits(QP.v) == 8) ? 8'd1 : 8'd2;
  end
  wire [7:0] o2;
endmodule
