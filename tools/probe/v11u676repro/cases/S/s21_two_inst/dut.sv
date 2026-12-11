module mid #(parameter type T = logic [3:0]) (input logic [7:0] d, output logic [7:0] c);
  if (1) begin : g
    typedef struct packed { T a; logic [3:0] b; } gen_t;
    gen_t j;
    always_comb j = d;
    assign c = j;
  end
endmodule
module top (input logic [7:0] d, output logic [7:0] c0, output logic [7:0] c1);
  typedef logic [3:0] n_t;
  mid u0 (.d(d), .c(c0));
  mid #(.T(n_t)) u1 (.d(d), .c(c1));
endmodule
