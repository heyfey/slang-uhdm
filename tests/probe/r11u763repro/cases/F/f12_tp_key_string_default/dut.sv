package p;
  class lru #(type K=string);
    protected bit m_hash[K];
    extern task t();
  endclass
  task lru::t();
    int n;
    foreach (m_hash[key]) n++;
  endtask
endpackage
module top;
  p::lru#(string) l;
  initial l = new;
endmodule
