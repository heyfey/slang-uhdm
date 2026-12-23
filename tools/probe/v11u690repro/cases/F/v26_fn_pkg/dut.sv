package p;
  function automatic bit f(int a);
    return a != 1;
  endfunction
endpackage
module top (output logic o [3]);
  for (genvar i = 0; i < 3; ++i) begin : g
    localparam bit H = p::f(i);
    assign o[i] = H;
  end
endmodule
