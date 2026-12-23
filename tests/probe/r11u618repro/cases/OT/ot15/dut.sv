module top(output real o);
  typedef logic [3:0] v_t;
  parameter v_t p = 10/0;
  assign o = p;
endmodule
