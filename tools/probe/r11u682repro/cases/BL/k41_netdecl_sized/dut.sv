module top(output logic [7:0] wa);
  wire [7:0] w = $bits(8'h1);
  assign wa = w;
endmodule
