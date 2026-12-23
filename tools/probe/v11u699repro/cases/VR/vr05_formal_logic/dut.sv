module top (input logic [3:0] d, output logic [3:0] q);
  function automatic logic [3:0] f(input struct { logic [3:0] slot[2]; logic v; } x);
    return x.slot[1];
  endfunction
  assign q = f('{slot: '{d, d}, v: 1'b1});
endmodule
