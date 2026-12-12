module top (output logic [7:0] o [3]);
  for (genvar i = 0; i < 3; ++i) begin : g
    localparam byte H = i == 2;
    assign o[i] = H;
  end
endmodule
