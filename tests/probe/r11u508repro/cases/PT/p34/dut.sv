interface ifc;
  localparam int a = 128;
  localparam int b = a + 1;
  typedef enum bit [b-1:0] { e0, e1 } e_t;
  e_t x;
endinterface
module top; ifc u(); endmodule
