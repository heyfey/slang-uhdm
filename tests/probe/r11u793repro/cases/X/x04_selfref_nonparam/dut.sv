package up;
  class q;
    q next;
  endclass
endpackage
module top;
  import up::*;
  q x;
  initial x = new;
endmodule
