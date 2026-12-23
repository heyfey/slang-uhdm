class W;
  process pr;
  task run();
    pr = process::self();
    if (process::self().status() == process::RUNNING) pr = null;
  endtask
endclass
module top;
  initial begin
    W w = new;
    w.run();
  end
endmodule
