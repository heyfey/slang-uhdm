module top (output logic o [3]);
  function automatic bit f(int a);
    for (int k = 0; k < 4; k++)
      if (k == a) return k > 1;
    return a < 0;
  endfunction
  for (genvar i = 0; i < 3; ++i) begin : g
    localparam bit H = f(i);
    assign o[i] = H;
  end
endmodule
