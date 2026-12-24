interface inner;
  logic q;
endinterface

module outer;
  module fi;
  endmodule
  fi u ();
endmodule

interface fi (inner t);
  logic d;
  assign d = 1'b0;
endinterface

module top;
  outer o ();
endmodule
