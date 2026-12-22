// r11u796 grid T: a module parameter typed by an imported typedef of a logic typedef
package up;
  typedef logic [3:0] f0_t;
  typedef f0_t ff_t;
endpackage
module top;
  import up::*;
  parameter ff_t MP = 1;
endmodule
