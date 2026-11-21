package p;
  class W;
    process pr;
    task run();
      pr = process::self();
    endtask
  endclass
endpackage
module top;
  initial begin
    p::W w = new;
    w.run();
  end
endmodule
