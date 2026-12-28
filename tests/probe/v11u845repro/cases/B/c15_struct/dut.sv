typedef struct packed {logic [3:0] a; logic [1:0] b;} s_t;
module sub #(parameter s_t p = '0) (output logic [31:0] n);
  assign n = $bits(p);
endmodule

module top(output logic [31:0] n);
  sub u0(.n(n));
endmodule
