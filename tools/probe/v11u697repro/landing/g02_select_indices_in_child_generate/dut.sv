module m #(parameter int N = 4) (input logic [1:0] p, input logic c, output logic [15:0] o [4], output logic [3:0] b);
  logic [15:0] mm [N];
  logic [1:0] outer_q;
  assign outer_q = p;
  for (genvar i = 0; i < N; i++) begin : init
    assign mm[i] = 16'(i) + 16'd4;
  end
  if (N > 2) begin : g
    logic [15:0] mem [N];
    logic [1:0] q;
    logic [1:0] r;
    logic [3:0] vec;
    wire [1:0] wq;
    assign mem = mm;
    assign q = p;
    assign wq = ~p;
    always_ff @(posedge c) r <= q;
    assign vec = {q, r};
    assign o[0] = mem[q];
    assign o[1] = mem[r + 2'd1];
    assign o[2] = mm[q];
    assign o[3] = mem[outer_q];
    assign b[0] = vec[q];
    assign b[1] = vec[wq];
    assign b[3:2] = vec[q +: 2];
    for (genvar k = 0; k < 1; k++) begin : n
      logic [1:0] nq;
      logic [15:0] nm;
      assign nq = q;
      assign nm = mem[nq];
    end
  end
endmodule
module top (input logic [1:0] p, input logic c, output logic [15:0] o0 [4], output logic [15:0] o1 [4], output logic [3:0] b0, b1);
  m u0 (p, c, o0, b0);
  m #(.N(4)) u1 (~p, c, o1, b1);
endmodule
