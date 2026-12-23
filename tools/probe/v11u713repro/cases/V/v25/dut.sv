typedef logic [3:0] nib_t;
typedef nib_t [1:0] sh_t;
module top (input logic [7:0] r, output logic [7:0] o);
  sh_t s;
  sh_t dq [$];
  sh_t fa [2];
  assign s = r;
  assign fa[0] = s;
  assign fa[1] = s;
  initial dq.push_back(s);
  assign o = fa[0] ^ fa[1];
endmodule
