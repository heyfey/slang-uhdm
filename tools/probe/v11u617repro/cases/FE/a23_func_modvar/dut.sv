module top #(parameter int W = 5) (input logic [W-1:0] a, output logic z);
  logic [W-1:0] mv;
  assign mv = a;
  function automatic logic par(); logic r = 0; foreach (mv[k]) r ^= mv[k]; return r; endfunction
  assign z = par();
endmodule
