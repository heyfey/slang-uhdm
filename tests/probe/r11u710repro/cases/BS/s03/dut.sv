package pk;
  typedef enum logic [2:0] {F32, F64, F16, F8, F16A} fp_format_e;
  function automatic int unsigned fp_width(fp_format_e fmt);
    case (fmt)
      F32: return 32; F64: return 64; F16: return 16;
      F8: return 8; F16A: return 16; default: return 0;
    endcase
  endfunction
  function automatic int unsigned sum();
    automatic int unsigned s;
    s = 0;
    for (int unsigned f = 0; f < 5; f++)
      s = s + fp_width(fp_format_e'(f));
    return s;
  endfunction
endpackage
module top (output int o);
  localparam int unsigned X = pk::sum();
  assign o = X;
endmodule
