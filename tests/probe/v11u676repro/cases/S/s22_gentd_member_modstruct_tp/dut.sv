module mid #(parameter type T = logic [3:0]) (input logic [7:0] d, output logic [7:0] c);
  typedef struct packed { T a; } in_t;
  if (1) begin : g
    typedef struct packed { in_t a; logic [3:0] b; } gen_t;
    gen_t j;
    always_comb j = d;
    assign c = j;
  end
endmodule
module top (input logic [7:0] d, output logic [7:0] c);
  mid u (.d(d), .c(c));
endmodule
