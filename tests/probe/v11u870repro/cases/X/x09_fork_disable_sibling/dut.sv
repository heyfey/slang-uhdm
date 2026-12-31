module top;
  int q, w;
  initial begin
    begin : sib
      w = 2;
    end
    fork
      disable sib;
      randsequence(go) go : { q = 4; }; endsequence
    join
    w = 4;
  end
endmodule
