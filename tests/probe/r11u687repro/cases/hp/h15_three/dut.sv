module top(input logic s, input logic j, input logic c, input logic [3:0] d, output logic [15:0] o);
  typedef struct packed {logic [1:0][7:0] k;} i_t;
  typedef struct packed {logic v; i_t m;} e_t;
  e_t [1:0] w;
  always_comb begin
    w = '0;
    w[s].m.k[j][3:0] = d;
  end
  assign o = w[0].m.k;
endmodule
