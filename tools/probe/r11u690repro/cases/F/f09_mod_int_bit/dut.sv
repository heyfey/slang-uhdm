module top (output logic o);
  function automatic int f(int n);
    return n == 2;
  endfunction
  localparam bit L = f(0);
  assign o = L;
endmodule
