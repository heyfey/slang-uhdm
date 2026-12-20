module top;
  bit [7:0] x;
  bit b[$];
  typedef bit q_t[$];
  initial begin
    b = q_t'({<< {x}});
  end
endmodule
