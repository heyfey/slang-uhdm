typedef logic [3:0] nib_t;
typedef nib_t [1:0] sh_t;
module top (input logic [7:0] r, output sh_t o);
  sh_t s;
  sh_t arr [2];
  assign s = r;
  assign arr[0] = s;
  assign arr[1] = s;
  assign o = arr[0] ^ arr[1];
endmodule
