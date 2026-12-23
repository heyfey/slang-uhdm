module top(output logic [7:0] wa);
  assign wa = $bits('h1) | 8'h0;
endmodule
