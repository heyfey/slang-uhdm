// landing 883 z04: assignment patterns and concatenations in initializers of packed structs and arrays
typedef struct packed { logic [31:0] a; logic [31:0] b; logic [31:0] c; } tri_t;
typedef struct packed { logic [7:0] x; logic [7:0] y; } xy_t;
module dut (input [7:0] i, output [95:0] o, output [15:0] p);
  localparam tri_t T0 = '{32'h30000002, 32'h30000001, 32'h30000000};
  localparam tri_t T1 = '{a: 32'd1, b: 32'd2, c: 32'd3};
  localparam tri_t T2 = {32'h1, 32'h2, 32'h3};
  localparam xy_t  X0 = '{default: 8'hff};
  localparam logic [1:0][7:0] ARR = '{8'h12, 8'h34};
  xy_t v;
  always_comb v = '{x: i, y: ~i};
  assign o = T0 ^ T1 ^ T2;
  assign p = v ^ X0 ^ ARR;
endmodule
