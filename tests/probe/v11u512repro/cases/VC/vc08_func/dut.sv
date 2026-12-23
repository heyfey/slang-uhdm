module top();
  function automatic logic [1:0] f(logic [3:0] x, logic [3:0] z);
    return {x, z}[4:3];
  endfunction
  logic [1:0] r = f(4'h3, 4'hc);
endmodule
