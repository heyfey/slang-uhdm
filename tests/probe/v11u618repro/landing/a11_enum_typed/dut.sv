typedef enum logic [1:0] { EA, EB } e_t;
module top(output real o);
  parameter e_t p = e_t'(1/0);
  assign o = p;
endmodule
