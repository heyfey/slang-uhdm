class K;
  int q, w;
  extern task t();
endclass
task K::t();
  w = 0;
  begin
    randsequence(go) go : { q = 4; }; endsequence
    w = 2;
  end
endtask
module top;
  K k;
  initial begin k = new; k.t(); end
endmodule
