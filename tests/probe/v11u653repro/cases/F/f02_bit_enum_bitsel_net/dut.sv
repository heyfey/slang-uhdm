module top(output wire [3:0] w);
  typedef enum bit {OFF, ON} sw_t;
  assign w[1] = ON;
  assign w[0] = OFF;
  assign w[3:2] = 2'b00;
endmodule
