module top(output logic o);
  function automatic logic f(input enum logic [1:0] {A, B} x = B);
    return x == A;
  endfunction
  assign o = f();
endmodule
