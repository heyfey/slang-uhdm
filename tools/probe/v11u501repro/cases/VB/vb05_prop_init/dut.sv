class W;
  process pr = process::self();
endclass
module top;
  initial begin
    W w = new;
  end
endmodule
