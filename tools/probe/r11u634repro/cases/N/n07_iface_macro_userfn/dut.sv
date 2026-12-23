`define HI(n) (f(n)-1)
function automatic int f(int n); return n*4; endfunction
interface ifc;
  logic [31:0] a;
endinterface
module dut(input logic [31:0] x0, output logic [7:0] d0);
  ifc r[2] ();
  assign r[0].a = x0;
  assign r[1].a = x0;
  assign d0 = r[0].a[`HI(2):0];
endmodule
