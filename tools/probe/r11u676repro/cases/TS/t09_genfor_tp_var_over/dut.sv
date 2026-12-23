module mid #(parameter type pl_t = logic [3:0]) (input logic [3:0] p, output logic [1:0][3:0] c);
  for (genvar j = 0; j < 2; j++) begin : g
    pl_t k;
    always_comb k = p;
    assign c[j] = k;
  end
endmodule
module top (input logic [3:0] p, output logic [1:0][3:0] c);
  typedef struct packed { logic [1:0] x; logic [1:0] y; } my_t;
  mid #(.pl_t(my_t)) u (.p(p), .c(c));
endmodule
