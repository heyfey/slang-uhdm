package pk;
  function automatic logic [4:0] sum(int unsigned w);
    automatic logic [4:0] s;
    s = '0;
    for (int unsigned f = 0; f < 5; f++) s[f] = (f < w);
    return s;
  endfunction
endpackage
module top (output logic [4:0] o, p);
  localparam logic [4:0] X = pk::sum(2);
  localparam logic [4:0] Y = pk::sum(2);
  assign o = X;
  assign p = Y;
endmodule
