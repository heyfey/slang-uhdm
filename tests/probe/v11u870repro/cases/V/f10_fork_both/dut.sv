module top;
  int q, w;
  initial fork
    begin
      randsequence(pa) pa : { q = 1; }; endsequence
      w = 1;
    end
    randsequence(pb) pb : { q = 2; }; endsequence
  join
endmodule
