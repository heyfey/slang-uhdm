module top #(parameter int P = 2) (output logic [2:0] o);
  function automatic bit f(int n);
    return n == P;
  endfunction
  for (genvar i = 0; i < 3; ++i) begin : g
    localparam bit L = f(i);
    assign o[i] = L;
  end
endmodule
