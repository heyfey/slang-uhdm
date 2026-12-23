module top(output logic o);
  function automatic bit f(int x);
    return x[0];
  endfunction
  parameter P = f(5);
  assign o = P;
endmodule
