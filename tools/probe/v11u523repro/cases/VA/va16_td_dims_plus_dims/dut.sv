typedef enum logic [1:0] { E0, E1, E2 } e_t;
typedef e_t [1:0] ea_t;
module top(input logic [3:0] d, output logic [11:0] o);
  ea_t [2:0] a [2];
  assign a[0] = {d, d, d};
  assign a[1] = ~a[0];
  assign o = a[d[0]];
endmodule
