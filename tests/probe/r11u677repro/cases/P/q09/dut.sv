module child(a, a);
  inout a;
endmodule
module dut(inout w);
  for (genvar k = 0; k < 3; k++) begin : g
    child u(w, w);
  end
endmodule
