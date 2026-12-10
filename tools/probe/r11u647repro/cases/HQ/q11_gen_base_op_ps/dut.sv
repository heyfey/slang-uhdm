typedef struct packed {
  logic [7:0] f;
  logic [7:0] g;
} e_t;
typedef struct packed {
  logic [3:0] b;
  e_t [3:0] arr;
} s_t;

module top (input e_t [3:0] a, output logic [7:0] o [2]);
  for (genvar d = 2; d <= 3; d++) begin : g
    assign o[d-2] = a[d-2].f[7:0];
  end
endmodule
