typedef logic [3:0] nib_t;
typedef nib_t [1:0] sh_t;
module top (input logic [7:0] r, output logic [7:0] o);
  var sh_t a;
  assign a = r;
  assign o = a;
endmodule
