module top #(parameter int P = 2) (output logic o);
  function automatic bit f(int n);
    return n == 2;
  endfunction
  if (P > 1) begin : g
    localparam bit L = f(P);
    assign o = L;
  end
endmodule
