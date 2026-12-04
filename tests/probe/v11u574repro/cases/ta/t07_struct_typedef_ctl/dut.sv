package fmt_pkg;
  typedef struct packed { logic [1:0] k; } fp_s;
  function automatic int unsigned fp_width(fp_s fmt);
    return fmt.k == 0 ? 32 : 16;
  endfunction
endpackage
module dut #(parameter fmt_pkg::fp_s FpFormat = '0) (output logic [3:0] o);
  assign o = 4'd1;
endmodule
