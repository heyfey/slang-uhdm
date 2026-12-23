package p;
  typedef int my_t;
  task t();
    int x;
    begin
      typedef bit q_t[$]; q_t v; v.push_back(1);
      x = 1;
    end
  endtask
endpackage
module top; endmodule
