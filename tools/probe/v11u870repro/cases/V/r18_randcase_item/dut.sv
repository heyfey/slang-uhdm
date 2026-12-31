module top;
  int q, w;
  initial begin
    randcase
      1: randsequence(go) go : { q = 4; }; endsequence
      2: w = 2;
    endcase
    w = 5;
  end
endmodule
