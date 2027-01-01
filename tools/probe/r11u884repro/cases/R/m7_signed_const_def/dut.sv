module sub (output logic signed [2:0] o);
  assign o = 3'sh7;
endmodule
module top (output logic signed [2:0] o);
  sub s (.o(o));
endmodule
