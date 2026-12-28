module sub #(parameter A = 4) (output logic [31:0] n);
  localparam p = {4'h1, 4'h2};
  assign n = $bits(p);
endmodule

module top(output logic [31:0] n);
  sub u0(.n(n));
endmodule
