package p;
  class obj;
  endclass
  class lru #(type K=obj);
    protected int m_hash[K];
    extern task t();
  endclass
  task lru::t();
    int n;
    foreach (m_hash[key]) n++;
  endtask
endpackage
module top;
  p::lru l;
  initial l = new;
endmodule
