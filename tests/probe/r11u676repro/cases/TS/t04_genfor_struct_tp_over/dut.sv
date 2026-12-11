module mid #(parameter type pl_t = logic [3:0]) (input logic [7:0] p, output logic [1:0][7:0] c);
  typedef struct packed { pl_t a; logic [3:0] b; } comp_t;
  for (genvar j = 0; j < 2; j++) begin : g
    comp_t k;
    always_comb begin
      k.a = p[3:0];
      k.b = p[7:4];
    end
    assign c[j] = k;
  end
endmodule
module top (input logic [7:0] p, output logic [1:0][7:0] c);
  typedef struct packed { logic [1:0] x; logic [1:0] y; } my_t;
  mid #(.pl_t(my_t)) u (.p(p), .c(c));
endmodule
