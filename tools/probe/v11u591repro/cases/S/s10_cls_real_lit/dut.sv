module dut(output logic o);
  class C;
    real x = 4'h5;
    realtime y = 8'hFF;
    time z = 4'h5;
  endclass
  C c = new;
  assign o = 1'b0;
endmodule
