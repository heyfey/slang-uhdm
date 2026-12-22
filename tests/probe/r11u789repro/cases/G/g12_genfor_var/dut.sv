// pass 789 grid G: g01's function onto a variable declared in a generate-for
module m(output logic [31:0] o [2]);
  function automatic int f(int a);
    return a + 1;
  endfunction
  for (genvar i = 0; i < 2; i++) begin : g
    logic [31:0] w;
    assign w = f(i);
    assign o[i] = w;
  end
endmodule
