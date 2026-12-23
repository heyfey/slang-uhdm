module top (output logic [3:0] o);
  localparam logic [5:0] EA = '{default: 1'b1};
  assign o = EA[3:0];
endmodule
