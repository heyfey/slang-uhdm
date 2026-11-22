`define SAFE_CLOG2(x) ( (((x)==1) || ((x)==0))? 1 : $clog2((x)))
package p;
  localparam int a = 128;
  localparam int b = `SAFE_CLOG2(a);
endpackage
module top; endmodule
