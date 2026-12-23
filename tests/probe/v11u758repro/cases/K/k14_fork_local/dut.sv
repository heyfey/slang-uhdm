package pk;
  class node;
    typedef bit e_t[string];
    int n;
    extern task g();
  endclass
  task node::g();
    fork
      begin
        e_t x;
        foreach (x[k]) n++;
      end
    join
  endtask
endpackage
module top;
endmodule
