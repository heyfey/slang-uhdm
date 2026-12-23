typedef logic [3:0] v_t;
module top(output real o);
  parameter v_t p = 10/0;
  assign o = p;
endmodule
