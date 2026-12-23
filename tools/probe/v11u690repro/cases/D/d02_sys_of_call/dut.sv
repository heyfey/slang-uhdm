module top (output logic [31:0] o [3]);
  function automatic int f(int a);
    return a * 3 + 2;
  endfunction
  for (genvar i = 0; i < 3; ++i) begin : g
    localparam int L = $clog2(f(i));
    assign o[i] = L;
  end
endmodule
