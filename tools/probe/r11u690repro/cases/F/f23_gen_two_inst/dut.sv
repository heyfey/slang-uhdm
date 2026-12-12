module m (output logic [2:0] o);
  function automatic bit f(int n);
    return n == 2;
  endfunction
  for (genvar i = 0; i < 3; ++i) begin : g
    localparam bit L = f(i);
    assign o[i] = L;
  end
endmodule
module top (output logic [8:0] o);
  m u0(.o(o[2:0]));
  m u1(.o(o[5:3]));
  m u2(.o(o[8:6]));
endmodule
