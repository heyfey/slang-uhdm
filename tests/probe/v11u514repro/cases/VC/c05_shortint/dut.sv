module top(output logic [15:0] o);
  function automatic shortint f(int x);
    return x + 1;
  endfunction
  parameter P = f(4);
  assign o = P;
endmodule
