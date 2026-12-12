module top(output logic [7:0] wa);
  localparam int P = $bits(4'h1);
  assign wa = P;
endmodule
