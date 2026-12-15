package p;
  function automatic logic [31:0] f(logic [31:0] state_in);
    logic [31:0] state_out;
    for (int k = 0; k < 8; k++) begin
      state_out[k*4  +: 4] = state_in[k*4  +: 4];
    end
    return state_out;
  endfunction : f
endpackage
module top #(parameter int N = 2) (input logic [31:0] a, output logic [31:0] y);
  logic [N:0][31:0] d;
  assign d[0] = a;
  for (genvar l = 0; l < N; l++) begin : g
    assign d[l+1] = p::f({d[l][1:0], d[l][31:2]});
  end
  assign y = d[N];
endmodule
