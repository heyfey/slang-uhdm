module top (output logic [7:0] o [2]);
  localparam logic [7:0] T [2] = '{8'hA5, 8'h3C};
  for (genvar i = 0; i < 2; i++) begin : g
    assign o[i] = T[i];
  end
endmodule
