package pk;
  function automatic logic [3:0] f(int unsigned n);
    automatic logic [3:0] r;
    r = 0;
    for (int unsigned i = 0; i < 4; i++)
      r[i] = (i < n);
    return r;
  endfunction
endpackage
module top (output logic [3:0] o [3]);
  localparam logic [3:0] X = pk::f(3);
  for (genvar i = 0; i < 3; i++) begin : g
    localparam logic [3:0] Y = X;
    assign o[i] = Y;
  end
endmodule
