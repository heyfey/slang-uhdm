// verifier 789 grid B (generate-scope call fold sizing): b67 with the package imported and its parameter read by its simple name
package pk;
  parameter logic [7:0] PK = 8'hA5;
endpackage
import pk::*;
module m(output logic [31:0] o [2]);
  function automatic int f(int a);
    if (PK[1]) return a + 1;
    return a;
  endfunction
  for (genvar i = 0; i < 2; i++) begin : g
    assign o[i] = f(i);
  end
endmodule
