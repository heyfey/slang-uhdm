package p;
  task t();
    bit [7:0] x;
    begin
      typedef int i_t; int y; y = i_t'(x);
    end
  endtask
endpackage
module top; endmodule
