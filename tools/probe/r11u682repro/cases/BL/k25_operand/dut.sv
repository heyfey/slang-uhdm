module top(output logic [7:0] wa);
  assign wa = 1 + $bits(4'h1);
endmodule
