`define RSALL randsequence(go) go : { q = 4; }; endsequence
module top;
  int q, w;
  initial begin
    w = 1;
    `RSALL
    w = 2;
  end
endmodule
