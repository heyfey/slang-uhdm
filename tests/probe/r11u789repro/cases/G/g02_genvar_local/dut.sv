// pass 789 grid G: g01 with a body of a local and two statements
module m(output logic [31:0] o [2]);
  function automatic int f(int a);
    int t;
    t = a;
    return t + 1;
  endfunction
  for (genvar i = 0; i < 2; i++) begin : g
    assign o[i] = f(i);
  end
endmodule
