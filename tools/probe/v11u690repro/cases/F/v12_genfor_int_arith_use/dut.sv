module top (output logic [31:0] o [3]);
  for (genvar i = 0; i < 3; ++i) begin : g
    localparam int H = i < 2;
    assign o[i] = H + 5;
  end
endmodule
