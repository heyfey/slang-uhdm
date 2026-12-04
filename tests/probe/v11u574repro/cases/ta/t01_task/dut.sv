package fmt_pkg;
  typedef enum logic [1:0] {FP32 = 0, FP16 = 1} fp_format_e;
  task automatic show(fp_format_e fmt);
    $display("%0d", fmt);
  endtask
endpackage
module dut #(parameter fmt_pkg::fp_format_e FpFormat = fmt_pkg::FP16) (output logic [3:0] o);
  assign o = 4'd1;
endmodule
