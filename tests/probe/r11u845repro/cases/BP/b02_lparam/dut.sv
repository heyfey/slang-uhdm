module top(output logic [31:0] n);
  localparam p = 16'h1234;
  assign n = $bits(p);
endmodule
