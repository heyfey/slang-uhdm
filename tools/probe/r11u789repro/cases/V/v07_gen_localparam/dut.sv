// pass 789 grid V: v01 with a localparam of the block (`localparam int J = i + 1`) as the actual
module m(output logic [31:0] o [3]);
  function automatic int f(bit [63:0] a);
    int nn; nn = 0; nn += ((a[1] != 0) ? 1 : 0); return nn;
  endfunction
  for (genvar i = 0; i < 3; i++) begin : g
    localparam int J = i + 1;
    assign o[i] = f(J);
  end
endmodule
