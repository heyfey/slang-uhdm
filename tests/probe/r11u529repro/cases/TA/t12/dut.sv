module top (input logic [7:0] d, output logic [7:0] o);
  typedef logic [7:0] b_t;
  typedef b_t pair_t [2];
  assign o = f(d);
  function automatic logic [7:0] f(input logic [7:0] x);
    pair_t q;
    q[0] = x;
    q[1] = ~x;
    return q[0] ^ q[1];
  endfunction
endmodule
