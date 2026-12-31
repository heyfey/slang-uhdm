module top;
  int q, w;
  initial begin : outer
    w = 1;
    begin : mid
      fork
        disable outer;
        randsequence(go) go : { q = 4; }; endsequence
      join
      q = w;
    end
    w = 4;
  end
endmodule
