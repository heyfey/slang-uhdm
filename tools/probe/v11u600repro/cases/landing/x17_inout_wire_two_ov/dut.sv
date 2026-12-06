interface bus #(parameter int W = 4)(inout wire pad);
  logic [W-1:0] d;
  modport m(inout pad, output d);
  modport s(inout pad, input d);
endinterface
module subm(bus.m p);
  assign p.d = '0;
endmodule
module top;
  wire pad;
  bus #(.W(6)) i1(.pad(pad));
  bus #(.W(8)) i2(.pad(pad));
  subm u1(.p(i1));
  subm u2(.p(i2));
endmodule
