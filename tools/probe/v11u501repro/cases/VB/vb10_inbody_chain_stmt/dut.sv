class W;
  function void seed();
    process::self().srandom(7);
  endfunction
endclass
module top;
  initial begin
    W w = new;
    w.seed();
  end
endmodule
