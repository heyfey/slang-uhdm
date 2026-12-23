// pass 789 grid G: g01's call at module level onto an element select
module m(output logic [31:0] o [2]);
  function automatic int f(int a);
    return a + 1;
  endfunction
  assign o[0] = f(1);
  assign o[1] = f(2);
endmodule
