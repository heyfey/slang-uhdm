typedef logic [3:0] nib_t;
typedef nib_t [1:0] sh_t;
interface ibus;
  var sh_t a [2];
endinterface
module top (input logic [7:0] r, output logic [7:0] o);
  ibus b ();
  assign b.a[0] = r;
  assign o = b.a[0];
endmodule
