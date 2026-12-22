// pass 789 grid V: v07 with the block's localparam declared with a based literal (`64'd6`)
module m(output logic [31:0] o [3]);
  function automatic int f(bit [63:0] a);
    int nn; nn = 0; nn += ((a[1] != 0) ? 1 : 0); return nn;
  endfunction
  for (genvar i = 0; i < 3; i++) begin : g
    localparam bit [63:0] J = 64'd6;
    assign o[i] = f(J);
  end
endmodule
