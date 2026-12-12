module top (output logic [31:0] o [3]);
  function automatic int f(int a);
    return a * 3;
  endfunction
  for (genvar i = 0; i < 3; ++i) begin : g
    localparam int L = f((i > 0) ? i : 4);
    assign o[i] = L;
  end
endmodule
