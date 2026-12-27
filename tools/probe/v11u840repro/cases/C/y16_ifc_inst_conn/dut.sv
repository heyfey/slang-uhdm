interface ifc (input logic [7:0] s);
endinterface
module top (input logic [3:0] a [3], input logic [7:0] b);
  for (genvar i = 0; i < 2; i++) begin : g
    ifc u_i (.s($bits(a[i])'(b)));
  end
endmodule
