package p;
  parameter logic [15:0][3:0] SB = {4'h4, 4'hD, 4'h5, 4'hE, 4'h0, 4'h8, 4'h7, 4'h6,
                                    4'h1, 4'h9, 4'hC, 4'hA, 4'h2, 4'h3, 4'hF, 4'hB};
  function automatic logic [31:0] f(logic [31:0] state_in, logic [15:0][3:0] sbox4);
    logic [31:0] state_out;
    for (int k = 0; k < 32/4; k++) begin
      state_out[k*4  +: 4] = sbox4[state_in[k*4  +: 4]];
    end
    return state_out;
  endfunction : f
endpackage
module top #(parameter int N = 2) (input logic [31:0] a, output logic [31:0] y);
  logic [N:0][31:0] d;
  assign d[0] = a;
  for (genvar l = 0; l < N; l++) begin : g
    assign d[l+1] = p::f({d[l][1:0], d[l][31:2]}, p::SB);
  end
  assign y = d[N];
endmodule
