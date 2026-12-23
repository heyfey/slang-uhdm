module top (output logic [2:0] o);
  function automatic bit f(int n);
    return n == 2;
  endfunction
  for (genvar i = 0; i < 3; ++i) begin : g
    localparam int L = (i + 1);
    assign o[i] = L[0];
  end
endmodule
