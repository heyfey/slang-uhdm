package p;
  typedef int my_t;
  task t();
    int x;
    begin
      typedef int m_t[string][$];
      x = 1;
    end
  endtask
endpackage
module top; endmodule
