package p;
  task t();
    int x;
    begin
      typedef struct packed {int a;} s_t;
      x = 1;
    end
  endtask
endpackage
module top; endmodule
