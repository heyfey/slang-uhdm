typedef struct packed {
  logic [7:0] f;
  logic [7:0] g;
} e_t;
typedef struct packed {
  logic [3:0] b;
  e_t [3:0] arr;
} s_t;

module top (input s_t s, output logic [3:0] o [2]);
  for (genvar d = 2; d <= 3; d++) begin : g
    assign o[d-2] = s.arr[d-2].f[0+:4];
  end
endmodule
