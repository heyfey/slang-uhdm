module dut #(parameter int N = 3, parameter int M = 2) (input logic [N*2-1:0] x, output logic [N*2-1:0] o);
  typedef enum logic [1:0] { A, B, C } e_t;
  e_t [N-1:0] v [M];
  for (genvar k = 0; k < M; k++) begin : g
    assign v[k] = x;
  end
  assign o = v[M-1];
endmodule
module top (input logic [7:0] x, output logic [7:0] o);
  dut #(.N(4)) u (.x(x), .o(o));
endmodule
