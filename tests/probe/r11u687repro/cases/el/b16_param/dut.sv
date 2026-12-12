module top #(parameter int N = 2) (input logic [1:0] i, output logic [2*N-1:0] o);
  typedef struct packed {logic a; logic b;} e_t;
  always_comb begin
    e_t [N-1:0] v;
    v = i;
    o = v;
  end
endmodule
