module dut (output logic o);
  var logic [7:0] v [4];
  initial foreach (v[i]) v[i] = 8'd0;
  assign o = 1'b0;
endmodule
