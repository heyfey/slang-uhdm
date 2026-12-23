typedef logic [3:0] nib_t;
typedef nib_t [1:0] sh_t;
module top (input logic [7:0] r, output logic [7:0] o);
  sh_t s;
  sh_t aa [int];
  assign s = r;
  initial aa[3] = s;
  assign o = s;
endmodule
