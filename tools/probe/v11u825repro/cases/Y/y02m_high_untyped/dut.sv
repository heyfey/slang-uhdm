module top(output logic [31:0] o);
  localparam c = $high(logic [7:2]);
  assign o = c;
endmodule
