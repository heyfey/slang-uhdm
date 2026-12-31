`define RSK randsequence
module top;
  int q, w;
  initial begin
    w = 1;
    `RSK(go) go : { q = 4; }; endsequence
    w = 2;
  end
endmodule
