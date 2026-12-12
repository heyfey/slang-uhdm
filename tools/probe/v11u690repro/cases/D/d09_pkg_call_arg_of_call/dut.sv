package p;
  function automatic int f(int a);
    return a * 3;
  endfunction
endpackage
module top (output logic [31:0] o [3]);
  function automatic int h(int a);
    return a + 1;
  endfunction
  for (genvar i = 0; i < 3; ++i) begin : g
    localparam int L = h(p::f(i));
    assign o[i] = L;
  end
endmodule
