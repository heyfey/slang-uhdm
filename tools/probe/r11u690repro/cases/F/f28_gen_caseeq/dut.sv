module top (output logic [2:0] o);
  for (genvar i = 0; i < 3; ++i) begin : g
    localparam bit L = (i === 2);
    assign o[i] = L;
  end
endmodule
