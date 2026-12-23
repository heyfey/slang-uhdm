// int'() of negative values and of a value with bit 31 set
module top(output int o);
  typedef enum int { A = int'(-1), B = int'(-5), C = int'(32'h8000_0001) } e_t;
  e_t e;
  assign e = B;
  assign o = e;
endmodule
