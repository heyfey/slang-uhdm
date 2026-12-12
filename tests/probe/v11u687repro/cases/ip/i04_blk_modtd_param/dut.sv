module top #(parameter int N = 2) (input logic [1:0] i, output logic [5:0] o);
  typedef struct packed {logic v; logic [N-1:0] k;} s_t;
  always_comb begin
    s_t [1:0] w;
    w = '0;
    w[i[0]].v = i[1];
    o = w;
  end
endmodule
