package p;
  function automatic int f(int a);
    return a * 3;
  endfunction
endpackage
module top (output logic [31:0] o [3]);
  for (genvar i = 0; i < 3; ++i) begin : g
    localparam int L = p::f(i) + 1;
    assign o[i] = L;
  end
endmodule
