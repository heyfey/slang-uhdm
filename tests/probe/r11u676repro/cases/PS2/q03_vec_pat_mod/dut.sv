module top (output logic [3:0] o);
  localparam logic [5:0] EA = '{1'b0, 1'b1, 1'b0, 1'b0, 1'b1, 1'b1};
  assign o = EA[3:0];
endmodule
