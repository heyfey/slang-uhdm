module leaf (output logic [3:0] o); assign o = 4'h1; endmodule
module top (output logic [3:0] o1, o2);
  module leaf (output logic [3:0] o); assign o = 4'h2; endmodule
  leaf l1(.o(o1));
  other u(.o(o2));
endmodule
module other (output logic [3:0] o);
  leaf l(.o(o));
endmodule
