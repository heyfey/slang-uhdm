module top(output logic [7:0] wa);
  assign wa[3:0] = $bits(8'h1);
  assign wa[7:4] = 0;
endmodule
