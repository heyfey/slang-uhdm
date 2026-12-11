package p;
  typedef struct packed { logic [1:0] x; logic [1:0] y; } my_t;
endpackage
module top (input logic [3:0] q, output logic [3:0] c);
  typedef p::my_t al_t;
  if (1) begin : g
    al_t k;
    always_comb k = q;
    assign c = k;
  end
endmodule
