package pk;
  class K;
    int q, w;
    task t();
      w = 0;
      begin
        randsequence(go) go : { q = 4; }; endsequence
        w = 2;
      end
    endtask
  endclass
endpackage
module top;
  pk::K k;
  initial begin k = new; k.t(); end
endmodule
