package pk;
  localparam int PN = 2;
endpackage
module sel #(parameter int W = 8, parameter int Q = 2) (input logic [W-1:0] i, output logic [3:0][1:0][2:0] o, output logic [W-1:0] r, output logic [W-1:0] s);
  localparam int ML = W / 4;
  logic [3:0][1:0][2:0] mm;
  logic [W-1:0] vec;
  assign vec = i;
  for (genvar a = 0; a < W; a++) begin : top_loop
    assign mm[a / ML][a % ML] = 3'(a);
  end
  if (1) begin : g
    localparam int N = W / 4;
    logic [3:0][N-1:0][2:0] m;
    for (genvar j = 0; j < W; j++) begin : h
      assign m[j / N][j % N] = mm[j / N][j % N] ^ 3'(j);
    end
    for (genvar j = 0; j < Q; j++) begin : part
      assign r[N*j +: N] = vec[N*j +: N];
      assign s[j + pk::PN] = vec[j + Q];
    end
    always_comb begin
      for (int x = 0; x < 2; x++) s[x] = vec[x + N];
    end
    assign o = m;
  end
  assign r[W-1:ML*Q] = '0;
  assign s[W-1:Q+pk::PN] = '0;
endmodule
module top (input logic [7:0] i, output logic [3:0][1:0][2:0] o0, output logic [3:0][1:0][2:0] o1,
            output logic [7:0] r0, output logic [7:0] r1, output logic [7:0] s0, output logic [7:0] s1);
  sel u0 (.i(i), .o(o0), .r(r0), .s(s0));
  sel #(.W(8), .Q(3)) u1 (.i(~i), .o(o1), .r(r1), .s(s1));
endmodule
