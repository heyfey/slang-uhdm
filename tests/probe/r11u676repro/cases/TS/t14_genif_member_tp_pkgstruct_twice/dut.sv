package p;
  typedef struct packed { logic [1:0] x; logic [1:0] y; } my_t;
endpackage
module mid #(parameter type pl_t = logic [3:0]) (input logic [7:0] q, output logic [7:0] c);
  typedef struct packed { pl_t a; logic [3:0] b; } comp_t;
  if (1) begin : g
    comp_t k;
    always_comb begin
      k.a = q[3:0];
      k.b = q[7:4];
    end
    assign c = k;
  end
endmodule
module top (input logic [7:0] q, output logic [7:0] c, output logic [7:0] d);
  mid #(.pl_t(p::my_t)) u (.q(q), .c(c));
  mid v (.q(q), .c(d));
endmodule
