// a file-scope DPI import that nothing calls, a pure one
import "DPI-C" pure function int pf(input int a, input int b);
module top; endmodule
