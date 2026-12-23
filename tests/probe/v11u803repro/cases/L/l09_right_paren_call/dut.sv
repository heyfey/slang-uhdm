`define CALL(F) F``(a, b)
module top(output logic [3:0] y);
  function automatic logic [3:0] ff(logic [3:0] p, logic [3:0] q); return p ^ q; endfunction
  logic [3:0] a, b;
  assign a = 4'h5;
  assign b = 4'h3;
  assign y = `CALL(ff);
endmodule
