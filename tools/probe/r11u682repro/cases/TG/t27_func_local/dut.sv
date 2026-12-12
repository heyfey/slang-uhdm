module top(input logic [7:0] pf, output logic [7:0] o);
  typedef logic [1:0][3:0] t;
  function automatic logic [7:0] f();
    t a [2];
    a[0] = pf;
    return a[0];
  endfunction
  assign o = f();
endmodule
