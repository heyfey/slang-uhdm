// r11u796 grid T: a package parameter typed by a typedef of a typedef, importer instantiated in a generate loop
package up;
  typedef bit [3:0] f0_t;
  typedef f0_t ff_t;
  parameter ff_t PA = 'h1;
endpackage
module leaf (output logic [3:0] o);
  import up::*;
  assign o = PA;
endmodule
module top (output logic [3:0] o [3]);
  for (genvar g = 0; g < 3; g++) begin : gg
    leaf u (.o(o[g]));
  end
endmodule
