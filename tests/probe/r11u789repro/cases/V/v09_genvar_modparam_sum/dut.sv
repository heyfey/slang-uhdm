// pass 789 grid V: the genvar beside a module parameter declared with a based literal (`f(i + Q)`): golden keeps the call
module m #(parameter bit [63:0] Q = 64'd2) (output logic [31:0] o [3]);
  function automatic int f(bit [63:0] a);
    int nn; nn = 0; nn += ((a[1] != 0) ? 1 : 0); return nn;
  endfunction
  for (genvar i = 0; i < 3; i++) begin : g
    assign o[i] = f(i + Q);
  end
endmodule
