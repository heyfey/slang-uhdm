package pk;
  time a [2] = '{4'h1, 4'h2};
endpackage
module dut(output logic [63:0] o);
  assign o = pk::a[0];
endmodule
