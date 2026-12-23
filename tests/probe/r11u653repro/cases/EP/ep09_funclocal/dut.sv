module top(output logic [3:0] w);
  function automatic logic [3:0] f();
    enum logic [1:0] { A, B } [1:0] e;
    e[0] = A;
    e[1] = B;
    return e;
  endfunction
  assign w = f();
endmodule
