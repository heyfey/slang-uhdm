package p;
  typedef bit pq_t[$];
  task t();
    bit [7:0] x;
    bit b[$];
    b = pq_t'({<< {x}});
  endtask
endpackage
module top; endmodule
