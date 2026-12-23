program pr;
  interface class Pb;
  endclass
  interface class Pa;
  endclass
  interface class Pt extends Pb, Pa;
  endclass
endprogram
module top;
endmodule
