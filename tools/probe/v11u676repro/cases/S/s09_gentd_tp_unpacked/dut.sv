module mid #(parameter type T = logic [3:0]) (input logic [7:0] d, output logic [7:0] c);
  if (1) begin : g
    typedef struct { T a; logic [3:0] b; } gen_t;
    gen_t j;
    always_comb begin j.a = d[3:0]; j.b = d[7:4]; end
    assign c = {j.a, j.b};
  end
endmodule
module top (input logic [7:0] d, output logic [7:0] c);
  mid u (.d(d), .c(c));
endmodule
