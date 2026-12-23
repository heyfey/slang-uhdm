module dut(output logic o);
  realtime a [2] = '{4'h1, 4'h2};
  real b [2] = '{8'hFF, 'h3};
  assign o = 1'b0;
endmodule
