package fmt_pkg;
  typedef enum logic [1:0] {FP32 = 0, FP16 = 1} fp_format_e;
endpackage
module dut #(parameter fmt_pkg::fp_format_e FpFormat = fmt_pkg::FP16) (output logic o);
  assign o = FpFormat == fmt_pkg::FP16;
endmodule
