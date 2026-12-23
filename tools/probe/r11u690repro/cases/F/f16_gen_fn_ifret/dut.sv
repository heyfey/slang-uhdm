module top (output logic [2:0] o);
  function automatic bit f(int n);
    if (n > 1) return n == 2; else return n == 0;
  endfunction
  for (genvar i = 0; i < 3; ++i) begin : g
    localparam bit L = f(i);
    assign o[i] = L;
  end
endmodule
