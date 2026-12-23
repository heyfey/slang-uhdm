module top(input logic k, output logic z);
  if (1) begin : blk
    enum logic [1:0] {IDLE, RUN, DONE} st;
    assign st = k ? RUN : IDLE;
    always_comb begin
      case (st)
        IDLE: z = 1'b0;
        RUN: z = 1'b1;
        default: z = 1'b0;
      endcase
    end
  end
endmodule
