package pk;
  parameter int PP = 3;
  function automatic int pf(int a);
    return a * 2;
  endfunction
endpackage
module m #(parameter int N = 3) (output logic [31:0] o [4], output logic [7:0] q);
  function automatic int f(int a);
    return a + 1;
  endfunction
  function automatic logic [7:0] v(int a);
    return a + 2;
  endfunction
  function automatic int s(bit [63:0] a);
    int nn; nn = 0; nn += ((a[1] != 0) ? 1 : 0); return nn;
  endfunction
  for (genvar i = 0; i < 2; i++) begin : g
    wire [15:0] w = f(i);
    logic [31:0] x;
    assign x = pk::pf(i);
    assign o[i] = s(i) + f(2);
  end
  if (N > 2) begin : h
    assign o[2] = f(pk::PP);
    assign o[3] = v(1);
    assign q = f(4);
  end
endmodule
