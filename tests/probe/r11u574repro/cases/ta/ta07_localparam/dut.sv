package fmt_pkg;
  typedef enum logic [1:0] {FP32 = 0, FP16 = 1} fp_format_e;
  function automatic int unsigned fp_width(fp_format_e fmt);
    return fmt == FP32 ? 32 : 16;
  endfunction
endpackage
module dut (output logic o);
  localparam fmt_pkg::fp_format_e L = fmt_pkg::FP16;
  assign o = L == fmt_pkg::FP16;
endmodule
