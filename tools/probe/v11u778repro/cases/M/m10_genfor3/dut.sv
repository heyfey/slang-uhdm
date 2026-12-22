module top(output logic [2:0] o);
  typedef struct packed { logic [7:0] u; logic [7:0] v; } q_t;
  localparam q_t QP = '{u: 8'h05, v: 8'd9};
  for (genvar i = 0; i < 3; i++) begin : blk
    assign o[i] = (QP.v == 8'd9) ? 1'b1 : 1'b0;
  end
endmodule
