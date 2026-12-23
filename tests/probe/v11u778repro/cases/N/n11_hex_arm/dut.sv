module top #(parameter int unsigned DEPTH = 3) (output logic [7:0] o);
  if (1) begin : blk
    assign o = (DEPTH == 3) ? 8'h1 : 8'h2;
  end
endmodule
