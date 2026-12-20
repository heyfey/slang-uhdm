package p;
  task automatic t(input bit [7:0] x, output bit b[$]);
    typedef bit q_t[$];
    b = q_t'({<< {x}});
  endtask
endpackage
module top;
endmodule
