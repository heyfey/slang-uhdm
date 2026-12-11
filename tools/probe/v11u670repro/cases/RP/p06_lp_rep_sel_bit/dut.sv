module top(output logic o);
  localparam logic L = {4{2'b10}}[5];
  assign o = L;
endmodule
