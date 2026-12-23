module core #(parameter int W = 8) (output logic [7:0] o);
  localparam logic [W-1:0] RC [2] = '{8'h01, 8'h82};
  assign o = RC[1];
endmodule
module top #(parameter bit E = 1) (output logic [7:0] o);
  if (E) begin : g
    core u(.o);
  end
endmodule
