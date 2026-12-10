module top(output logic [3:0] o);
  function automatic logic [3:0] fn(input enum logic [1:0] {FA0, FA1} [1:0] a);
    return a;
  endfunction
  assign o = fn('0);
endmodule
