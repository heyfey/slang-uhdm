package pk;
  function automatic logic [4:0] sum(int unsigned w);
    automatic logic [4:0] s;
    s = '0;
    for (int unsigned f = 0; f < 5; f++) s[f] = (f < w);
    return s;
  endfunction
endpackage
module leaf #(parameter int unsigned K = 1) (output logic [4:0] o);
  localparam logic [4:0] X = pk::sum(K);
  assign o = X;
endmodule
module top (output logic [4:0] o0, o1, o2);
  leaf #(.K(2)) u0 (.o(o0));
  leaf #(.K(2)) u1 (.o(o1));
  leaf #(.K(4)) u2 (.o(o2));
endmodule
