interface sel_if #(
  parameter type DATA_TYPE = logic [3:0],
  parameter int  N         = 2
) ();
  function automatic DATA_TYPE mux(logic [N-1:0] s, DATA_TYPE [N-1:0] v);
    return v[s[0]];
  endfunction
  function automatic DATA_TYPE pass(DATA_TYPE v);
    return v;
  endfunction
endinterface
module top (input logic [3:0] a, output logic [3:0] y);
  sel_if #(.DATA_TYPE(logic [3:0])) u_sel ();
  assign y = u_sel.pass(a);
endmodule
