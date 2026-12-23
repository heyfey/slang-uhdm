interface ifc;
  if (1) begin : g
    class A #(type T = int);
    endclass
  end
endinterface
module top;
  ifc u();
endmodule
