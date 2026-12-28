module sub #(parameter A = 4) (output logic [31:0] n);
  localparam p = 3'b101 ^ 3'b001;
  assign n = $bits(p);
endmodule

module top(output logic [31:0] n);
  sub u0(.n(n));
endmodule
