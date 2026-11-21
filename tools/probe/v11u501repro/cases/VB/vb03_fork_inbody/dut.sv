class W;
  process ps[2];
  task run();
    fork
      ps[0] = process::self();
      ps[1] = process::self();
    join
  endtask
endclass
module top;
  initial begin
    W w = new;
    w.run();
  end
endmodule
