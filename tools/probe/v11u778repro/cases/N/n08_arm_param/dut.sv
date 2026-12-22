module top #(parameter int unsigned DEPTH = 3, parameter logic [7:0] V = 8'd5) (output logic [7:0] o);
  if (1) begin : blk
    assign o = (DEPTH == 3) ? V : 8'd2;
  end
endmodule
