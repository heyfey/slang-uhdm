package p;
  typedef struct packed { logic [1:0] x; logic [1:0] y; } my_t;
endpackage
module top (input logic [3:0] q, output logic [3:0] c);
  if (1) begin : g
    p::my_t k;
    always_comb k = q;
    assign c = k;
  end
endmodule
