package p;
  class comp;
    extern task t();
  endclass
  task comp::t();
    bit found;
    found = 1'b1;
  endtask
endpackage
module top;
  p::comp h; initial h = new;
endmodule
