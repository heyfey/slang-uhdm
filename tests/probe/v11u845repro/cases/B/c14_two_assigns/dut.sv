module sub #(parameter p = 16'h1234, parameter q = 8'h1) (output logic [31:0] n, output logic [31:0] m);
  assign n = $bits(p), m = $bits(q);
endmodule

module top(output logic [31:0] n);
  logic [31:0] m;
  sub u0(.n(n), .m(m));
endmodule
