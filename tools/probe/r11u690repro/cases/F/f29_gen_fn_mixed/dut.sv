module top (output logic [2:0] o);
  function automatic int f(int n);
    if (n > 1) return n == 2; else return n + 1;
  endfunction
  for (genvar i = 0; i < 3; ++i) begin : g
    localparam int L = f(i);
    assign o[i] = L[0];
  end
endmodule
