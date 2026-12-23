// pass 789 grid G: g01 with an INT body (`return a - 1`) and a genvar actual
module m(output logic [31:0] o [2]);
  function automatic int f(int a);
    return a - 1;
  endfunction
  for (genvar i = 0; i < 2; i++) begin : g
    assign o[i] = f(i + 2);
  end
endmodule
