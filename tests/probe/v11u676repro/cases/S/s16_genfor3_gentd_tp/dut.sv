module mid #(parameter type T = logic [3:0]) (input logic [7:0] d, output logic [7:0] c [3]);
  for (genvar i = 0; i < 3; i++) begin : g
    typedef struct packed { T a; logic [3:0] b; } gen_t;
    gen_t j;
    always_comb j = d;
    assign c[i] = j;
  end
endmodule
module top (input logic [7:0] d, output logic [7:0] c [3]);
  mid u (.d(d), .c(c));
endmodule
