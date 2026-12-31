class O;
  class K;
    int q, w;
    task t();
      begin
        randsequence(go) go : { q = 4; }; endsequence
        w = 2;
      end
    endtask
  endclass
endclass
module top;
  O::K k;
  initial begin k = new; k.t(); end
endmodule
