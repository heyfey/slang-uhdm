// landing 881 z04: a constant function call, a select of a parameter, a package parameter, an enum value
package pk;
  parameter int PW = 8;
  typedef enum logic [1:0] {A = 2'd0, B = 2'd2} e_t;
  function automatic int twice(int v); return v * 2; endfunction
endpackage
module dut import pk::*; (input [PW-1:0] i, output [PW-1:0] o, output [3:0] n, output e_t e);
  localparam int N  = twice(PW);
  localparam [15:0] TBL = 16'hC3A5;
  localparam [3:0] NIB = TBL[7:4];
  localparam BIT = TBL[0];
  localparam int CL = $clog2(N);
  assign o = i + N[PW-1:0];
  assign n = NIB + {3'b0, BIT} + CL[3:0];
  assign e = B;
endmodule
