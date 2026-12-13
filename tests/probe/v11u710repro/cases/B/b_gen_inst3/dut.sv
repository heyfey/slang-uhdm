package pk;
  function automatic logic [4:0] sum(int unsigned w);
    automatic logic [4:0] s;
    s = '0;
    for (int unsigned f = 0; f < 5; f++) s[f] = (f < w);
    return s;
  endfunction
endpackage
module leaf (output logic [4:0] o);
  localparam logic [4:0] X = pk::sum(3);
  assign o = X;
endmodule
module top (output logic [4:0] o [3]);
  for (genvar i = 0; i < 3; i++) begin : g
    leaf u (.o(o[i]));
  end
endmodule
