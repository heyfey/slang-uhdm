module sub #(parameter int a = 8);
  localparam int b = a + 1;
  typedef enum bit [b-1:0] { e0, e1 } e_t;
  e_t x;
endmodule
module top; sub #(.a(16)) u(); endmodule
