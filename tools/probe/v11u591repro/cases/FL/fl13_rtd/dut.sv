module dut(output logic o);
  localparam real P = 1.0e10; typedef realtime rt_t;
  rt_t a;
  assign a = P;
  assign o = 1'b0;
endmodule
