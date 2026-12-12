package p;
  typedef struct packed {logic a; logic b;} e_t;
endpackage
module top(input logic [1:0] i, output logic [3:0] o);
  always_comb begin
    p::e_t [1:0] v;
    v = i;
    o = v;
  end
endmodule
