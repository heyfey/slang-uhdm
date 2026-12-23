package pp;
  localparam logic [7:0] T [2] = '{8'h98, 8'hf3};
  localparam logic [7:0] U [3] = '{8'h01, 8'h02, 8'h03};
endpackage
package fp;
  function automatic logic [7:0] f(logic [7:0] b, logic [7:0] m [2]);
    return b ^ m[0] ^ m[1];
  endfunction
  function automatic logic [7:0] f3(logic [7:0] m [3], logic [7:0] b);
    return b ^ m[0] ^ m[2];
  endfunction
endpackage
module leaf (input logic [7:0] d, output logic [7:0] o0, o1, o2, o3);
  import pp::T;
  import fp::*;
  function automatic logic [7:0] loc(logic [7:0] b, logic [7:0] m [2]);
    return b + m[1];
  endfunction
  assign o0 = f(d, T);
  assign o1 = loc(d, T);
  assign o2 = f3(pp::U, d);
  assign o3 = fp::f(d, pp::T);
endmodule
module top(input logic [7:0] d, output logic [7:0] o [3][4], output logic [7:0] x);
  for (genvar i = 0; i < 2; i++) begin : g
    leaf u(d, o[i][0], o[i][1], o[i][2], o[i][3]);
  end
  if (1) begin : h
    leaf u(~d, o[2][0], o[2][1], o[2][2], o[2][3]);
    assign x = fp::f(d, pp::T);
  end
endmodule
