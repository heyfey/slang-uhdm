module child(a, a);
  inout a;
endmodule
module dut(inout w);
  child u0(w, w);
endmodule
