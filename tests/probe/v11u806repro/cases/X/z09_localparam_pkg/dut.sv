package pa;
  localparam int N = 1;
  localparam int M = 2;
endpackage
package pb;
  localparam int N = 3;
endpackage
module dut import pa::*; import pb::N; (output int o);
  assign o = N + M;
endmodule
