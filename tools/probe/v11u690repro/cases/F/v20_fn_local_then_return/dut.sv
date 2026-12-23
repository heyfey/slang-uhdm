module top (output logic o [3]);
  function automatic bit f(int a);
    bit r;
    r = a == 2;
    return r;
  endfunction
  for (genvar i = 0; i < 3; ++i) begin : g
    localparam bit H = f(i);
    assign o[i] = H;
  end
endmodule
