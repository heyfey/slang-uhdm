typedef logic [3:0] nib_t;
typedef nib_t [2:0] tri_t;
interface bus;
  tri_t q [2];
  tri_t single;
endinterface
module cell_m #(parameter int N = 2) (input logic [11:0] r, output logic [11:0] o);
  tri_t grid [2][3];
  tri_t rng [0:N-1];
  for (genvar i = 0; i < N; i++) begin : g
    tri_t loc [2];
    assign loc[0] = r;
    assign loc[1] = ~r;
    assign rng[i] = loc[0] ^ loc[1];
  end
  for (genvar a = 0; a < 2; a++) begin : ga
    for (genvar b = 0; b < 3; b++) begin : gb
      assign grid[a][b] = r;
    end
  end
  assign o = rng[0] ^ grid[1][2];
endmodule
module top (input logic [11:0] r, output logic [11:0] o0, o1, o2);
  bus b ();
  assign b.q[0] = r;
  assign b.q[1] = r;
  assign b.single = r;
  cell_m c0 (.r(r), .o(o0));
  cell_m #(.N(3)) c1 (.r(b.q[1]), .o(o1));
  assign o2 = b.q[0] ^ b.single;
endmodule
