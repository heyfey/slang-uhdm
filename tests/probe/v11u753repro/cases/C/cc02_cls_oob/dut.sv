package p;
  class c;
    bit b[$];
    extern task t(input bit [7:0] x);
  endclass
  task c::t(input bit [7:0] x);
    typedef bit q_t[$];
    b = q_t'({<< {x}});
  endtask
endpackage
module top;
endmodule
