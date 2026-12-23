module top;
  function automatic logic [2:0] f(logic [3:0] p, logic [3:0] q);
    return {p, q}[5:3];
  endfunction
  logic [2:0] r;
  initial r = f(4'd1, 4'd2);
endmodule
