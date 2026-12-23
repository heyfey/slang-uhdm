module top(output logic [7:0] o);
  localparam L = 7 ^ 2;
  assign o = L;
endmodule
