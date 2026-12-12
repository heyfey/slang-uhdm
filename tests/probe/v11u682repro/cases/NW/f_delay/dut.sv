module top(output wire [7:0] wa);
  wire [7:0] #2 n = $bits('1);
  assign wa = n;
endmodule
