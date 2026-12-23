module top (output logic [31:0] o);
  if (1) begin : g
    localparam logic [31:0] T [4] = '{32'h1100_0011, 32'h2200_0022, 32'h3300_0033, 32'h4400_0044};
    assign o = T[2];
  end
endmodule
