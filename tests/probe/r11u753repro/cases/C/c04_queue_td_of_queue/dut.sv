package p;
  task t();
    bit [7:0] x;
    begin
      typedef bit q_t[$]; bit b[$]; b = q_t'(b);
    end
  endtask
endpackage
module top; endmodule
