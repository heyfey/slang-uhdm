typedef logic [3:0] nib_t;
typedef nib_t [1:0] sh_t;
module top #(parameter int N = 3) (input logic [7:0] r, output logic [7:0] o);
  sh_t pa [N];
  sh_t pb [0:N-1];
  assign pa[0] = r;
  assign pb[N-1] = r;
  assign o = pa[0] ^ pb[N-1];
endmodule
