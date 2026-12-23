module mid #(parameter type T = logic [3:0]) (input logic [7:0] d, output logic [7:0] c);
  if (1) begin : g
    typedef struct packed { T a; logic [3:0] b; } gen_t;
    if (1) begin : h
      gen_t j;
      always_comb j = d;
      assign c = j;
    end
  end
endmodule
module top (input logic [7:0] d, output logic [7:0] c);
  mid u (.d(d), .c(c));
endmodule
