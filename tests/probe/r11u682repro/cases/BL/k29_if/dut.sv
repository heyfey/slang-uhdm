module top(input logic s, output logic [7:0] wa);
  always_comb if (s) wa = $bits('h1); else wa = 0;
endmodule
