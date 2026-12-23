module c (input logic a, output logic o);
  assign o = a;
endmodule
module top (output logic [2:0] o);
  function automatic bit f(int n);
    return n == 2;
  endfunction
  for (genvar i = 0; i < 3; ++i) begin : g
    localparam bit L = f(i);
    c u(.a(L), .o(o[i]));
  end
endmodule
