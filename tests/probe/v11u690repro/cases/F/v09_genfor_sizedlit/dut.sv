module top (output logic o [3]);
  for (genvar i = 0; i < 3; ++i) begin : g
    localparam bit H = i == 2'b10;
    assign o[i] = H;
  end
endmodule
