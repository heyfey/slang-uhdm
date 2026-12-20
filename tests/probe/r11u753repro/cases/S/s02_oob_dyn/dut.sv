package pk;
  class c;
    extern task t(input bit [7:0] p);
  endclass
  task c::t(input bit [7:0] p);
    typedef bit d_t[];
    d_t d;
    d = d_t'({<<{p}});
  endtask
endpackage
module top; endmodule
