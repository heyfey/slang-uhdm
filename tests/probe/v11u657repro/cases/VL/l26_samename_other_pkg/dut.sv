package cfg_pkg;
  typedef struct packed { logic [3:0] lo; logic [2:0] hi; } pair_s;
endpackage
package alt_pkg;
  typedef cfg_pkg::pair_s pair_s;
endpackage
module dut (input logic [6:0] d, output logic [6:0] q);
  logic [$bits(alt_pkg::pair_s)-1:0] v;
  assign v = d;
  assign q = v;
endmodule
