module m(output logic [31:0] o);
  function automatic int f(bit [63:0] a);
    int nn; nn = 0; nn += ((a[1] != 0) ? 1 : 0); return nn;
  endfunction
  localparam int Q = 6;
  assign o = f(Q);
endmodule
module top(output logic [31:0] t [3]);
  for (genvar i = 0; i < 3; i++) begin : g
    m u(.o(t[i]));
  end
endmodule
