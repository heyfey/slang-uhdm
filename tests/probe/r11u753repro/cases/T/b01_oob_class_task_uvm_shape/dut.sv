package p;
  class c;
    extern task t();
  endclass
  task c::t();
    int x;
    begin
      bit be[$];
      typedef bit bit_q_t[$];
      x = 1;
    end
  endtask
endpackage
module top; endmodule
