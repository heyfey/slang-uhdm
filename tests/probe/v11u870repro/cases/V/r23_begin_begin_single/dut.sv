module top;
  int q, w;
  initial begin
    w = 1;
    begin
      begin
        randsequence(go) go : { q = 4; }; endsequence
      end
    end
    w = 2;
  end
endmodule
