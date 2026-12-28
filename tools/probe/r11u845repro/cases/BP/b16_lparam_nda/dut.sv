module top(output logic [31:0] n);
  localparam p = 16'h1234;
  wire [31:0] w = $bits(p);
  assign n = w;
endmodule
