// ownParamNoImportFold547: v11u547 attack SH/a13_function_use
package p;
  parameter int N = 3;
endpackage
module dut import p::*; #(parameter int N = 5) (input logic [7:0] a, output logic [7:0] y);
  function automatic logic [7:0] f(input logic [7:0] x);
    return x + N;
  endfunction
  assign y = f(a);
endmodule
