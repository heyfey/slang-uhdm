typedef logic [31:0] ele_t;
typedef ele_t [1:0] sh_t;
module top(input logic [63:0] r, output logic [63:0] o);
  sh_t a;
  for (genvar i = 0; i < 2; i++) begin : g
    sh_t q [2];
    assign q[0] = r;
  end
  assign a = g[1].q[0];
  assign o = a;
endmodule
