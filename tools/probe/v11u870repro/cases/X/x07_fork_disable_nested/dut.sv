module top;
  int q, w;
  initial begin : outer
    fork
      begin
        disable outer;
      end
      randsequence(go) go : { q = 4; }; endsequence
    join
    w = 4;
  end
endmodule
