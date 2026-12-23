module top(output logic [95:0] o);
  localparam logic [95:0] P = 96'(80'h1);
  assign o = P;
endmodule
