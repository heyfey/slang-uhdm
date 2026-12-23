module top(input logic [3:0] s, output logic [7:0] wa);
  assign wa = $bits(s);
endmodule
