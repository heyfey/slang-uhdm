package fmt_pkg;
  typedef enum logic [1:0] {FP32 = 0, FP16 = 1} fp_format_e;
  function automatic int unsigned fp_width(fp_format_e fmt);
    return fmt == FP32 ? 32 : 16;
  endfunction
endpackage
module dut import fmt_pkg::*; #(parameter fp_format_e FpFormat = FP16) (output logic [3:0] o);
  assign o = 4'd1;
endmodule
