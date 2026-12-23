package fmt_pkg;
  typedef enum logic [1:0] {FP32 = 0, FP16 = 1} fp_format_e;
  function automatic int unsigned fp_width(fp_format_e fmt);
    return fmt == FP32 ? 32 : 16;
  endfunction
endpackage
module sub #(parameter fmt_pkg::fp_format_e F = fmt_pkg::FP32) (output logic [3:0] o);
  assign o = 4'(fmt_pkg::fp_width(F));
endmodule
module dut (output logic [3:0] o1, o2);
  sub #(.F(fmt_pkg::FP16)) u1(o1);
  sub u2(o2);
endmodule
