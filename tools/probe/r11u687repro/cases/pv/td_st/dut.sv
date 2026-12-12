module top(input logic [1:0] i, output logic [3:0] o);
  typedef struct packed {logic a; logic b;} e_t;
  typedef e_t [1:0] a_t;
  always_comb begin
    a_t v;
    v = i;
    o = v;
  end
endmodule
