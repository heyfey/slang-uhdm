module top(output wire [7:0] wa);
  wire [7:0] #2 n = $bits(5);
  assign wa = n;
endmodule
