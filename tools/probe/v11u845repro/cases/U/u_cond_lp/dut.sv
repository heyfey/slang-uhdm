module sub #(parameter A = 4) (output logic [31:0] n);
  localparam p = A > 2 ? 8'd1 : 8'd2;
  assign n = $bits(p);
endmodule

module top(output logic [31:0] n);
  sub u0(.n(n));
endmodule
