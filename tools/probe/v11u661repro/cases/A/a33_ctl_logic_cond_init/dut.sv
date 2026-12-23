module top(input logic k, output logic z);
  if (1) begin : blk
    logic p = (1 > 0) ? 1'b1 : 1'b0;
    assign z = p;
  end
endmodule
