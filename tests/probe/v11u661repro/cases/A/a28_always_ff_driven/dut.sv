module top(input logic clk, input logic k, output logic z);
  if (1) begin : blk
    enum logic {LO, HI} p;
    always_ff @(posedge clk) p <= k ? HI : LO;
    assign z = p;
  end
endmodule
