module top(input logic [3:0] b, output logic [3:0] o, output logic [3:0] p);
  let A = 1;
  assign o = A;
  function automatic logic [3:0] f();
    return A;
  endfunction
  assign p = f();
endmodule
