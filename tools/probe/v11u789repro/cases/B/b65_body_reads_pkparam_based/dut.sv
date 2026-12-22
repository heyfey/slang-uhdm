// verifier 789 grid B (generate-scope call fold sizing): b63 with the package parameter declared by a based literal
package pk;
  parameter int PW = 'd1;
endpackage
module m(output logic [31:0] o [2]);
  function automatic int f(int a);
    return a + pk::PW;
  endfunction
  for (genvar i = 0; i < 2; i++) begin : g
    assign o[i] = f(i);
  end
endmodule
