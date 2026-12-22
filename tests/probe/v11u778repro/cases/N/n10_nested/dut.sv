module top #(parameter int unsigned DEPTH = 3, parameter int unsigned W = 2) (output logic [7:0] o);
  if (1) begin : blk
    assign o = (DEPTH == 3) ? ((W == 2) ? 8'd1 : 8'd3) : 8'd2;
  end
endmodule
