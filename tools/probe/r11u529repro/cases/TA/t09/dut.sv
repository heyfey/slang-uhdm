module top (input logic [7:0] d, output logic [7:0] o);
  typedef logic [3:0] nib_t [2];
  assign o = f(d);
  function automatic logic [7:0] f(input logic [7:0] x);
    nib_t n [2];
    n[0][0] = x[3:0];
    n[1][1] = x[7:4];
    return {n[0][0], n[1][1]};
  endfunction
endmodule
