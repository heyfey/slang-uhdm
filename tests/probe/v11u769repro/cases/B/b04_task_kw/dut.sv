package up;
  class q #(type T=int, type U=int);
  endclass
  class comp;
    extern task run();
  endclass
  task comp::run();
    bit f;
    begin
      q#(int) tr;
      f = 1;
    end
  endtask
endpackage
module top;
  import up::*;
  comp c;
  initial c = new;
endmodule
