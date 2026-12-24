module top(output logic [31:0] o);
  localparam int P = $high(logic [3:0]);
  assign o = P;
endmodule
