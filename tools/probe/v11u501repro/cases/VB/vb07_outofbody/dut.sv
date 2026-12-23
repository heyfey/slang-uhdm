class W;
  process pr;
  extern task run();
endclass
task W::run();
  pr = process::self();
endtask
module top;
  initial begin
    W w = new;
    w.run();
  end
endmodule
