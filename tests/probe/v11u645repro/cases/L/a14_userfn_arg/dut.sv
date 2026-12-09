module top(output logic [3:0] o);
  let A = 5;
  function automatic logic [3:0] g(logic [3:0] x);
    return x + 1;
  endfunction
  assign o = g(A);
endmodule
