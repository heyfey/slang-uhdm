module top (input logic [3:0] d, output logic [3:0] q);
  function automatic logic [3:0] f(input struct { struct { logic [3:0] a; logic c; } slot[2]; logic v; } x);
    return x.slot[1].a;
  endfunction
  assign q = f('{slot: '{'{a: d, c: 1'b0}, '{a: d, c: 1'b1}}, v: 1'b1});
endmodule
