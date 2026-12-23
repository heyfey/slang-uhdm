module top (input logic [3:0] d, output logic [3:0] o);
  typedef logic t2_t [2][2];
  assign o = f(d);
  function automatic logic [3:0] f(input logic [3:0] x);
    t2_t a;
    a[0][0] = x[0]; a[0][1] = x[1]; a[1][0] = x[2]; a[1][1] = x[3];
    return {a[0][0], a[1][1], a[0][1], a[1][0]};
  endfunction
endmodule
