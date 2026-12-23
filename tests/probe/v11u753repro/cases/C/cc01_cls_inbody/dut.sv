package p;
  class c;
    bit b[$];
    task t(input bit [7:0] x);
      typedef bit q_t[$];
      b = q_t'({<< {x}});
    endtask
  endclass
endpackage
module top;
endmodule
