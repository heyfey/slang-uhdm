module top (output logic [2:0] o);
  function automatic bit f(int n);
    return n == 2;
  endfunction
  for (genvar i = 0; i < 3; ++i) begin : g
    localparam bit L = f(f(i));
    assign o[i] = L;
  end
endmodule
