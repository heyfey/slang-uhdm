module dut(output logic o);
  localparam real P = 1.0e10;
  class C;
    real x = P;
  endclass
  C c = new;
  assign o = 1'b0;
endmodule
