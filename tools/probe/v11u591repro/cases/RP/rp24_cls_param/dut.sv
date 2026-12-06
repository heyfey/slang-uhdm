module dut(output logic o);
  class C #(real R = 1.0e10);
    real x = R;
  endclass
  C c = new;
  assign o = 1'b0;
endmodule
