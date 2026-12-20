package p;
  typedef bit q_t[$];
  task automatic t(input bit [7:0] x, output bit b[$]);
    b = q_t'({<< {x}});
  endtask
endpackage
module top;
endmodule
