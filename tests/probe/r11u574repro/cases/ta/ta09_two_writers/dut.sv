package fmt_pkg;
  typedef enum logic [1:0] {FP32 = 0, FP16 = 1} fp_format_e;
  function automatic int unsigned w1(fp_format_e fmt);
    return 1;
  endfunction
  function automatic int unsigned w2(input fp_format_e fmt);
    return 2;
  endfunction
endpackage
module dut #(parameter fmt_pkg::fp_format_e FpFormat = fmt_pkg::FP16) (output logic o);
  assign o = FpFormat == fmt_pkg::FP16;
endmodule
