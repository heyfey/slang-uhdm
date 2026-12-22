// verifier 789 grid B (generate-scope call fold sizing): an imported package parameter as the actual, read by its simple name
package pk;
  parameter int PW = 1;
endpackage
import pk::*;
module m(output logic [31:0] o [2]);
  function automatic int f(int a);
    return a + 1;
  endfunction
  for (genvar i = 0; i < 2; i++) begin : g
    assign o[i] = f(PW + i);
  end
endmodule
