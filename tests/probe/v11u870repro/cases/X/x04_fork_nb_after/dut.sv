module top;
  int q, w;
  initial begin
    fork
      begin : nb
        w = 1;
      end
      randsequence(go) go : { q = 4; }; endsequence
    join
    w = 4;
  end
endmodule
