package a10_pkg;
  parameter int PN = 3;
  class C #(int N = 2);
    int a [N];
    int b [PN];
    int c [N*2];
  endclass
  class D;
    int d [PN];
    logic [3:0] e [PN+1];
  endclass
endpackage
module a10_class_param ();
  import a10_pkg::*;
  C #(4) c4;
  D d0;
endmodule
