module dut(input logic [7:0] a, output logic [7:0] z);
  var x;
  assign x = a[0];
  assign z = {7'b0, x};
endmodule
