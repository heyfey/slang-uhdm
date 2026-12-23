// r11u796 grid T: a module parameter typed by the module's own typedef of a typedef
module top;
  typedef bit [3:0] f0_t;
  typedef f0_t ff_t;
  parameter ff_t PA = 1;
endmodule
