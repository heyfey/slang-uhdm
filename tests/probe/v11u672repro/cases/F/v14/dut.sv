package aa;
  class C;
    task t;
      input logic [3:0] a;
      reg [$bits(a)-1:0] v;
      v = a;
    endtask
  endclass
endpackage
module top;
endmodule
