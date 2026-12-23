package p;
  task t(); endtask
endpackage
module top;
  import p::*;
  if (1) begin : b
    initial t();
  end
endmodule
