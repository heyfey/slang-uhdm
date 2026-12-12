module top(input logic [1:0] i, input logic s, output logic [3:0] o);
  typedef struct packed {logic a; logic b;} e_t;
  always_comb begin
    e_t [1:0] v;
    v = '0;
    v[s].a = i[0];
    v[0] = i;
    o = v;
  end
endmodule
