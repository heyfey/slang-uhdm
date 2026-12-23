module top #(parameter int unsigned DEPTH = 3) (output logic [7:0] o);
  if (1) begin : blk
    assign o = (DEPTH == 4) ? 8'd1 : 8'd2;
  end
endmodule
