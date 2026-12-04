package fmt_pkg;
  typedef enum logic [1:0] {FP32 = 0, FP16 = 1} fp_format_e;
  function automatic int unsigned w1(fp_format_e fmt);
    return 1;
  endfunction
endpackage
interface ifc #(parameter fmt_pkg::fp_format_e F = fmt_pkg::FP16);
  logic z;
endinterface
module dut (output logic o);
  ifc i();
  assign o = i.z;
endmodule
