module ch #(parameter int W = 8) (output logic [W-1:0] o);
  localparam logic [W-1:0] RC [2] = '{8'h01, 8'h82};
  assign o = RC[1];
endmodule
module top(output logic [15:0] o);
  ch #(.W(16)) u(.o(o));
endmodule
