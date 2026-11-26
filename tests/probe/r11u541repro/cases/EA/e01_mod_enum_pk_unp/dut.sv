// rank 29: a module-body `e_t [N-1:0] v [M]` (module enum typedef), def-view net typespec.
module dut (input logic [5:0] x, output logic [11:0] o);
  localparam int N = 2, M = 2;
  typedef enum logic [2:0] { A = 3'b011, B = 3'b100 } e_t;
  e_t [N-1:0] v [M];
  for (genvar s = 0; s < M; s++) begin : g
    assign v[s] = x;
    assign o[s*6 +: 6] = v[s];
  end
endmodule
