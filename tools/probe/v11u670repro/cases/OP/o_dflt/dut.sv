module ch #(parameter int W = 8) (output logic [W-1:0] o);
  localparam logic [W-1:0] RC [2] = '{default: 8'h05};
  assign o = RC[1];
endmodule
module top(output logic [15:0] o);
  ch #(.W(16)) u(.o(o));
endmodule
