module mid #(parameter type T = logic [3:0]) (input logic [7:0] d, output logic [7:0] c, output logic [7:0] c2);
  if (1) begin : g
    struct packed { T a; logic [3:0] b; } j;
    typedef struct packed { T a; logic [3:0] b; } gen_t;
    gen_t j2;
    always_comb j = d;
    always_comb j2 = d;
    assign c = j;
    assign c2 = j2;
  end
endmodule
module top (input logic [7:0] d, output logic [7:0] c, output logic [7:0] c2);
  mid u (.d(d), .c(c), .c2(c2));
endmodule
