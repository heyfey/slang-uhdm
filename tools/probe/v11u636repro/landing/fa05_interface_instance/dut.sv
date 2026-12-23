interface ifc(input logic [3:0] i);
  logic [3:0] v;
  assign v = i;
endinterface
module top(input logic [3:0] a, output logic [3:0] y);
  function automatic logic [3:0] inc(input logic [3:0] v);
    return v + 1;
  endfunction
  ifc u(.i(inc(a)));
  assign y = u.v;
endmodule
