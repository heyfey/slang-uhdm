typedef enum logic [2:0] {X0, X1} e_t;
module sub #(parameter e_t p = X1) (output logic [31:0] n);
  assign n = $bits(p);
endmodule

module top(output logic [31:0] n);
  sub u0(.n(n));
endmodule
