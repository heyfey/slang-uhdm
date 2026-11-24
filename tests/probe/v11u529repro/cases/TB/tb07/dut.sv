package pk;
  typedef logic [5:0] six_t [3];
endpackage
module top(input logic [1:0] sel, output logic [5:0] o, output logic [5:0] p);
  import pk::*;
  function automatic logic [5:0] f(input logic [1:0] s);
    six_t v;
    v[0] = 6'd1; v[1] = 6'd2; v[2] = 6'd3;
    return v[s];
  endfunction
  function automatic logic [5:0] g(input logic [1:0] s);
    pk::six_t v;
    v[0] = 6'd10; v[1] = 6'd20; v[2] = 6'd30;
    return v[s];
  endfunction
  assign o = f(sel);
  assign p = g(sel);
endmodule
