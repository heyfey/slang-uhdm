package pk;
  function automatic logic [4:0] sum(int unsigned w);
    automatic logic [4:0] s;
    s = '0;
    for (int unsigned f = 0; f < 5; f++) s[f] = (f < w);
    return s;
  endfunction
endpackage
module top #(parameter logic [4:0] X = pk::sum(2)) (output logic [4:0] o);
  assign o = X;
endmodule
