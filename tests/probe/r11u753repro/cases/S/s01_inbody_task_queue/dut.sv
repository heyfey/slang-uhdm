package pk;
  class c;
    task t(input bit [7:0] p);
      typedef bit q_t[$];
      q_t q;
      q = q_t'({<<{p}});
    endtask
  endclass
endpackage
module top; endmodule
