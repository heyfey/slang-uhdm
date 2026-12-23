import "DPI-C" function void f(input int a, output int b, inout int c, input int d = 4);
import "DPI-C" task t(input bit [7:0] x, output logic [3:0] y);
module top;
  int b, c;
  logic [3:0] y;
  initial begin f(1, b, c); t(8'h3, y); end
endmodule
