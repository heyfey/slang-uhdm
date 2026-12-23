module leaf (output logic o); assign o = 1'b1; endmodule
module top (output logic o);
  leaf l(.o(o));
endmodule
config cfg;
  design work.top;
  default liblist work;
endconfig
