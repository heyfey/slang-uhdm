module core #(parameter int W = 8) (output logic [7:0] o [2]);
  for (genvar i = 0; i < 2; i++) begin : g
    localparam logic [W-1:0] RC [2] = '{8'h01, 8'h82};
    assign o[i] = RC[1];
  end
endmodule
module top(output logic [7:0] o [2]);
  core u(.o);
endmodule
