// pass 789 grid G: g02 with a literal actual inside the generate-for
module m(output logic [31:0] o [2]);
  function automatic int f(int a);
    int t;
    t = a;
    return t + 1;
  endfunction
  for (genvar i = 0; i < 2; i++) begin : g
    assign o[i] = f(3);
  end
endmodule
