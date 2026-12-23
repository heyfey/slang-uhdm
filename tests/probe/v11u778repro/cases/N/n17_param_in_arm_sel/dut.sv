module top #(parameter int unsigned DEPTH = 3) (input logic [7:0] a, output logic [7:0] o);
  if (1) begin : blk
    assign o = (DEPTH == 3) ? 8'd1 : a;
  end
endmodule
