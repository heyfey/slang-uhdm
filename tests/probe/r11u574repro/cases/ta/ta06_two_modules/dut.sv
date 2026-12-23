package fmt_pkg;
  typedef enum logic [1:0] {FP32 = 0, FP16 = 1} fp_format_e;
  function automatic int unsigned fp_width(fp_format_e fmt);
    return fmt == FP32 ? 32 : 16;
  endfunction
endpackage
module sub #(parameter fmt_pkg::fp_format_e F = fmt_pkg::FP32) (output logic o);
  assign o = F == fmt_pkg::FP32;
endmodule
module dut #(parameter fmt_pkg::fp_format_e FpFormat = fmt_pkg::FP16) (output logic o, output logic p);
  fmt_pkg::fp_format_e v;
  assign v = FpFormat;
  assign o = v == fmt_pkg::FP16;
  sub #(.F(FpFormat)) u(.o(p));
endmodule
