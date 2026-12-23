package fmt_pkg;
  typedef enum logic [1:0] {FP32 = 0, FP16 = 1} fp_format_e;
  function automatic int unsigned fp_width(fp_format_e fmt);
    return fmt == FP32 ? 32 : 16;
  endfunction
endpackage
module dut #(parameter fmt_pkg::fp_format_e FpFormat = fmt_pkg::FP16,
             localparam int unsigned W = fmt_pkg::fp_width(FpFormat)) (output logic [W-1:0] o);
  assign o = '0;
endmodule
