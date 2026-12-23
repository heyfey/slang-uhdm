module top (output logic [7:0] o [3]);
  for (genvar k = 0; k < 3; k++) begin : blk
    assign o[k] = (k == 1) ? 8'd1 : 8'd2;
  end
endmodule
