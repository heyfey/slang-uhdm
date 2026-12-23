interface ifc #(parameter W = 4'h4) ();
endinterface
module top;
  ifc #(.W(6'd9)) i();
endmodule
