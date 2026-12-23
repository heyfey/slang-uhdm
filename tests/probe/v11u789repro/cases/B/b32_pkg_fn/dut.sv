// verifier 789 grid B (generate-scope call fold sizing): a package function of the genvar onto an element select
package pk;
  function automatic int pf(int a);
    return a * 2;
  endfunction
endpackage
module m(output logic [31:0] o [2]);
  for (genvar i = 0; i < 2; i++) begin : g
    assign o[i] = pk::pf(i);
  end
endmodule
