module top;
  int r;
  task automatic t();
    typedef int q_t[$];
    static q_t a;
    a.push_back(1);
    r = a.size();
  endtask
endmodule
