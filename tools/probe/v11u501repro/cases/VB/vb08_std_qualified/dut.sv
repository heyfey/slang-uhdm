class W;
  std::process pr;
  task run();
    pr = std::process::self();
  endtask
endclass
module top;
  initial begin
    W w = new;
    w.run();
  end
endmodule
