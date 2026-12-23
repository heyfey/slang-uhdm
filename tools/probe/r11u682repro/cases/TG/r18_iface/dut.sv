interface ifc;
  typedef logic [1:0] t;
  for (genvar i = 0; i < 1; i++) begin : g
    t w [2];
  end
endinterface
module top(input logic [1:0] a, output logic [1:0] o);
  ifc u();
  assign o = a;
endmodule
