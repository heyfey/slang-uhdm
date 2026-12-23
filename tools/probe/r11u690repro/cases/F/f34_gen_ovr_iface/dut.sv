interface I #(parameter bit P = 1) ();
  logic d;
endinterface
module top (output logic [2:0] o);
  function automatic bit f(int n);
    return n == 2;
  endfunction
  for (genvar i = 0; i < 3; ++i) begin : g
    localparam bit L = f(i);
    I #(.P(L)) u();
    assign u.d = L;
    assign o[i] = u.d;
  end
endmodule
