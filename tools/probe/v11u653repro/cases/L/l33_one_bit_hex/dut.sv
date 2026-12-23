module top(output logic o);
  enum logic {J0 = 1'h0, J1 = 1'h1} jv;
  assign jv = J1;
  assign o = jv;
endmodule
