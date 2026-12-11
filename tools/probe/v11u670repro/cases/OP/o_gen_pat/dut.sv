module ch #(parameter int W = 8) (output logic [W-1:0] o);
  if (1) begin : g
    localparam logic [W-1:0] RC [2] = '{8'h01, 8'h82};
    assign o = RC[1];
  end
endmodule
module top(output logic [15:0] o);
  ch #(.W(16)) u(.o(o));
endmodule
