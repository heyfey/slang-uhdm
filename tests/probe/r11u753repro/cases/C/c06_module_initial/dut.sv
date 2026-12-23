module top;
  bit [7:0] x;
  bit b[$];
  initial begin
    typedef bit q_t[$];
    b = q_t'({<< {x}});
  end
endmodule
