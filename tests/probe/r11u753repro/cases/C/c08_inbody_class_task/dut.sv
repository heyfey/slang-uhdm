package p;
  class c;
    task t();
      bit [7:0] x;
      begin
        typedef bit q_t[$];
        bit b[$];
        b = q_t'({<< {x}});
      end
    endtask
  endclass
endpackage
module top; endmodule
