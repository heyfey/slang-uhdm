interface ifc(input logic c);
  if (1) begin : g
    enum logic {A, B} s;
    assign s = c ? A : B;
  end
endinterface
module top(input logic c, output logic o);
  ifc i(c);
  assign o = c;
endmodule
