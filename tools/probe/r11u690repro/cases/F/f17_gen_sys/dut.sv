module top (output logic [2:0] o);
  for (genvar i = 0; i < 3; ++i) begin : g
    localparam int L = $clog2(i);
    assign o[i] = L[0];
  end
endmodule
