module c #(parameter bit P = 1) (output logic o);
  assign o = P;
endmodule
module top (output logic [2:0] o);
  function automatic bit f(int n);
    return n == 2;
  endfunction
  for (genvar i = 0; i < 3; ++i) begin : g
    localparam bit L = f(i);
    c #(.P(L)) u(.o(o[i]));
  end
endmodule
