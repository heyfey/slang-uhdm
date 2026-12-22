// verifier 789 grid B (generate-scope call fold sizing): b63 with a logic [7:0] package parameter read by a bit select
package pk;
  parameter logic [7:0] PK = 8'hA5;
endpackage
module m(output logic [31:0] o [2]);
  function automatic int f(int a);
    if (pk::PK[1]) return a + 1;
    return a;
  endfunction
  for (genvar i = 0; i < 2; i++) begin : g
    assign o[i] = f(i);
  end
endmodule
