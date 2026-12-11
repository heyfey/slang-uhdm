module top (output logic [3:0] o);
  localparam logic [5:0] EA = 6'(19);
  assign o = EA[3:0];
endmodule
