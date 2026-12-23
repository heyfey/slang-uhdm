`define AP2(OP) '{3, NO``OP}
module top(output int y);
  localparam int NOEEEEE = 2;
  typedef int arr_t [2];
  arr_t a;
  assign a = `AP2(EEEEE);
  assign y = a[1];
endmodule
