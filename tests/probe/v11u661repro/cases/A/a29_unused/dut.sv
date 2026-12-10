module top(input logic k, output logic z);
  if (1) begin : blk
    enum logic {LO, HI} p;
  end
  assign z = k;
endmodule
