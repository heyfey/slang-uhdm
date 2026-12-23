int label = 7;
interface ifc; logic v; endinterface
module top(output logic o);
  ifc label();
  assign o = label.v;
endmodule
