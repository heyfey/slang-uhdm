module top(input logic k, output logic z);
  if (1) begin : blk
    enum logic [1:0] {IDLE, RUN, DONE} st = RUN;
  end
  assign z = k;
endmodule
