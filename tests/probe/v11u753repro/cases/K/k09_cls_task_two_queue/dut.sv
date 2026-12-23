package q;
  class c;
    int r;
    task f(int n);
      typedef int iq_t[$];
      typedef int jq_t[$];
      iq_t q;
      jq_t b;
      q.push_back(n);
      b.push_back(n);
      r = q.size() + b.size();
    endtask
  endclass
endpackage
module top;
  import q::*;
  c h;
  int r;
  initial begin
    h = new;
    h.f(3);
  end
endmodule
