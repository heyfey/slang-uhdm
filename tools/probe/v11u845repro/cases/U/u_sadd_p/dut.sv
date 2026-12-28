module sub #(parameter A = 4, parameter p = 8'd1 + 8'd2) (output logic [31:0] n);
  assign n = $bits(p);
endmodule

module top(output logic [31:0] n);
  sub u0(.n(n));
endmodule
