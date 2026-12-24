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
  assign d = t.q;
endinterface

module top;
  outer o ();
endmodule
