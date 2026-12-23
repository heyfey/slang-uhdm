typedef enum logic [1:0] { E0, E1, E2 } e_t;
module sub #(parameter int N = 2, parameter int M = 3) (input logic [1:0] d, output logic [2*N-1:0] o);
  e_t [N-1:0] a [M];
  for (genvar i = 0; i < M; i++) begin : g
    assign a[i] = {N{e_t'(d)}};
  end
  assign o = a[M-1];
endmodule
module top(input logic [1:0] d, output logic [7:0] o);
  sub #(.N(4), .M(2)) u(.d(d), .o(o));
endmodule
