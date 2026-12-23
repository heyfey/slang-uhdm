module top(input logic [3:0] d, output logic [3:0] o);
  function automatic logic [3:0] f(input logic [3:0] x);
    return ~x;
  endfunction
  let A = f(d);
  assign o = A;
endmodule
