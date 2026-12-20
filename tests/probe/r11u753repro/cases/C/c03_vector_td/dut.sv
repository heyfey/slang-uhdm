package p;
  task t();
    bit [7:0] x;
    begin
      typedef logic [3:0] v_t; logic [3:0] y; y = v_t'(x);
    end
  endtask
endpackage
module top; endmodule
