package p;
  typedef struct packed { logic [1:0] x; logic [1:0] y; } my_t;
endpackage
module top (input logic [7:0] q, output logic [7:0] c);
  if (1) begin : g
    typedef p::my_t pl_t;
    typedef struct packed { pl_t a; logic [3:0] b; } comp_t;
    comp_t k;
    always_comb begin
      k.a = q[3:0];
      k.b = q[7:4];
    end
    assign c = k;
  end
endmodule
