module sub #(parameter type T = logic) (output logic o);
  wire T r;
  assign r = '0;
  assign o = ^r;
endmodule
module top (output logic o);
  sub u (.o(o));
endmodule
