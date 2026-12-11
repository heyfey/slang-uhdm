module top(output logic [7:0] o, output logic [3:0] p);
  localparam bit [7:0] LP = 8'hC3;
  for (genvar i = 0; i < 8; i++) begin : g
    assign o[i] = LP[i];
  end
  for (genvar j = 0; j < 4; j++) begin : h
    localparam bit [3:0] BL = 4'h9;
    assign p[j] = BL[j];
  end
endmodule
