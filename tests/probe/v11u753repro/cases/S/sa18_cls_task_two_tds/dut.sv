package p;
  class c;
    int r;
    task t();
      typedef int iq_t[$];
      typedef bit [7:0] bq_t[$];
      iq_t q;
      bq_t b;
      q.push_back(1);
      b.push_back(8'(q[0]));
      r = q.size() + b.size();
    endtask
  endclass
endpackage
module top;
  import p::*;
endmodule
