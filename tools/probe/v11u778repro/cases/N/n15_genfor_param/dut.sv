module top #(parameter int unsigned DEPTH = 3) (output logic [7:0] o [3]);
  for (genvar k = 0; k < 3; k++) begin : blk
    assign o[k] = (DEPTH == 3) ? 8'd1 : 8'd2;
  end
endmodule
