package p;
  function automatic bit f(int n);
    return n == 2;
  endfunction
endpackage
module top (output logic [2:0] o);
  for (genvar i = 0; i < 3; ++i) begin : g
    localparam bit L = p::f(i);
    assign o[i] = L;
  end
endmodule
