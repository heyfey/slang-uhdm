module top(output logic [3:0] o);
  localparam logic [3:0] L = {4{2'b10}}[5:2];
  assign o = L;
endmodule
