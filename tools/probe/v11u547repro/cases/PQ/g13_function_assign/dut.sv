// pkgQualVsIpsColons547: v11u547 attack PQ/g13_function_assign
package tp;
  parameter logic [3:0][15:0] RC = {16'h0123, 16'hfedc, 16'h1111, 16'h2222};
endpackage
module dut(input logic [1:0] i, output logic [3:0] o);
  function automatic logic [3:0] f(input logic [1:0] k);
    logic [3:0] r;
    r = tp::RC[k][0 +: 4];
    return r;
  endfunction
  assign o = f(i);
endmodule
