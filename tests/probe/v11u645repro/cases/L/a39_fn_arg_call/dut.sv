module top(input logic [3:0] b, output logic [3:0] o);
  let A = 1;
  function automatic logic [3:0] f(logic [3:0] x);
    return A;
  endfunction
  assign o = f(b);
endmodule
